//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package CalculationsPackage {
	
	private import ISQ::*;
	private import ScalarValues::*;
	private import CoSMAPackage::*;
	private import ScalarFunctions::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import TechnicalComponentsPackage::*;
	private import NumericalFunctions::*;
	private import ControlFunctions::*;
	private import Parts::*;	
	
	calc def rollupPowerGeneration  {
		in system: System;
		return :> ISQ::power = system.subparts->select {
			in sys : Part;
			sys istype PowerProvider 
		}
		->collect {
			in sys : PowerProvider;
			sys.powerGenerated
		}
		->sum();
	}
	
	calc def rollupPowerConsumption  {
		in system: System;
		return :> ISQ::power = system.subparts->select {
			in sys : Part;
			sys istype PowerConsumer 
		}
		->collect {
			in sys : PowerConsumer;
			sys.powerLoad
		}
		->sum();
	}	
	
	
	calc def calculateTliDeltaV {
		doc /* Calculates the required Delta-V for a Hohmann-like Translunar Injection. */
		in mu_Earth :> gravitationalParameter;
		in r_leo :> ISQ::length;
		in r_apoapsis :> ISQ::length;
		return deltaV :> ISQ::speed = (mu_Earth * (2/r_leo - 2/(r_leo + r_apoapsis)))^(1/2) - (mu_Earth / r_leo)^(1/2);
	}

	calc def calculateLoiDeltaV {
		doc /* Calculates the required braking Delta-V for Lunar Orbit Insertion from a hyperbolic approach. */
		in v_inf :> ISQ::speed;
		in mu_Moon :> gravitationalParameter;
		in r_periapsis :> ISQ::length;
		return deltaV :> ISQ::speed = (v_inf^2 + 2*mu_Moon/r_periapsis)^(1/2) - (mu_Moon/r_periapsis)^(1/2);
	}

	calc def sumCosts {
		doc /* Sums the major cost categories to find the total program cost. */
		in r_d :> currency;
		in mfg :> currency;
		in ops :> currency;
		in personnel :> currency;
		return total :> currency = r_d + mfg + ops + personnel;
	}

	calc def calculateReliability {
		doc /* Calculates the reliability of a component over time using the exponential failure distribution. */
		in failureRate :> ISQ::frequency;
		in missionTime :> ISQ::duration;
		return reliability : RatioValue = exp(-(failureRate * missionTime)) as RatioValue;
	}
	
	calc def evaluateMissionSuccess {
		doc /* Evaluates the overall mission success based on the achievement of primary objectives. */
		in crewSafe : Boolean;
		in landed : Boolean;
		in samplesReturned : Boolean;
		in instrumentsDeployed : Boolean;
		return isSuccess : Boolean = crewSafe and landed and samplesReturned and instrumentsDeployed;
	}

	calc def calculateMassBudgetStep {
		doc /* Calculates the remaining mass of a vehicle after a mission event. */
		in initialMass :> ISQ::mass;
		in propellantUsed :> ISQ::mass;
		in jettisonedMass :> ISQ::mass;
		return finalMass :> ISQ::mass = initialMass - propellantUsed - jettisonedMass;
	}
	
	calc def calculatePowerMargin {
		doc /* Calculates the difference between available power and the sum of all electrical loads. */
		in sourcePower :> ISQ::power;
		in totalLoadPower :> ISQ::power;
		return powerMargin :> ISQ::power = sourcePower - totalLoadPower;
	}

	calc def calculateDeltaV {
		doc /* Calculates the maximum change in velocity a stage can provide using the Tsiolkovsky Rocket Equation. */
		in isp :> specificImpulse;
		attribute g0 :> ISQ::acceleration = 1 [gn] {
			doc /* Standard gravity. It converts the specific impulse (a duration) to the effective exhaust velocity. */
		}
		in m0 :> ISQ::mass;
		in mf :> ISQ::mass;
		return deltaV :> ISQ::speed = isp * g0 * ln(m0 / mf);
	}
	
	calc def calculateLaunchStageDeltaV {
		doc /* Calculates the delta-v of one burn of a launch stage (like S-IC, S-II or S-IVB). The stage carries an upper stack. The stage has the given propellant at ignition and burns the given propellant mass. The caller gives the effective specific impulse for the burn (the vacuum value for a burn in space, a mean value for a burn from the atmosphere into space). */
		in stage: RocketStage;
		in payloadStack: HardwareComponent[*];
		in propellantAtIgnition :> ISQ::mass;
		in propellantBurned :> ISQ::mass;
		in isp :> specificImpulse;

		payloadMass = sumGrossMass(payloadStack);
		initialMass = stage.dryMass + propellantAtIgnition + payloadMass;
		finalMass = initialMass - propellantBurned;

		return deltaV :> ISQ::speed = calculateDeltaV(isp, initialMass, finalMass);
	}

	calc def calculateSpacecraftBurnDeltaV {
		doc /* Calculates the delta-v of one burn of a self-propelled spacecraft (CSM or LM stage). The burn uses all propellant of the spacecraft. The payload stack is every part that the spacecraft carries during the burn. */
		in spacecraft: PropelledSpacecraft;
		in payloadStack: HardwareComponent[*];

		payloadMass = sumGrossMass(payloadStack);
		initialMass = spacecraft.dryMass + spacecraft.propellantMass + payloadMass;
		finalMass = spacecraft.dryMass + payloadMass;
		isp = spacecraft.specificImpulse;
		
		return deltaV :> ISQ::speed = calculateDeltaV(isp, initialMass, finalMass);
	}
	
	calc def sumGrossMass {
		doc /* A utility to sum the gross (fully fueled) mass of a set of components. */
		in components: HardwareComponent[*];
		return totalMass :> ISQ::mass = sum(components.totalMass);
	}
	
	calc def sumDryMass {
		doc /* A utility to sum the dry mass of a set of components. */
		in components: FuelledComponent[*];
		return totalMass :> ISQ::mass = sum(components.dryMass);
	}

	calc def SumPowerGenerated {
		doc /* Sums the generated power of the power providers of one power domain. The caller names the parts of the domain. A part of another domain does not count. */
		in providers: PowerProvider[*];
		return total :> ISQ::power = sum(providers.powerGenerated);
	}

	calc def SumPowerLoad {
		doc /* Sums the electrical load of the power consumers of one power domain. The caller names the parts of the domain. A part of another domain does not count. */
		in consumers: PowerConsumer[*];
		return total :> ISQ::power = sum(consumers.powerLoad);
	}

	calc def CalculatePhaseEnergy {
		doc /* Calculates the energy that a constant power gives or takes in one mission phase. */
		in phasePower :> ISQ::power;
		in phaseDuration :> ISQ::duration;
		return phaseEnergy :> ISQ::energy = phasePower * phaseDuration;
	}

	calc def CalculateBatteryEnergy {
		doc /* Calculates the stored energy of identical batteries from the nominal voltage and the capacity of one battery. */
		in nominalVoltage :> ISQ::voltage;
		in capacityEach :> ISQ::electricCharge;
		in batteryCount : Integer;
		return storedEnergy :> ISQ::energy = batteryCount * nominalVoltage * capacityEach;
	}

	calc def CalculateRelativeDeviation {
		doc /* Calculates the deviation of a model mass from a reference mass, as a ratio of the reference mass. A negative value means that the model mass is less than the reference mass. */
		in modelMass :> ISQ::mass;
		in referenceMass :> ISQ::mass;
		return deviation : RatioValue = (modelMass - referenceMass) / referenceMass;
	}

	calc def IsWithinTolerance {
		doc /* Checks that the size of a relative deviation is not more than the tolerance. */
		in deviation : RatioValue;
		in tolerance : RatioValue;
		return withinTolerance : Boolean = abs(deviation) <= tolerance;
	}

	calc def CalculateCommunicationAvailability {
		doc /* Calculates the share of the mission duration with an open communication link. The blackout duration is the sum of the unplanned blackouts. */
		in missionDuration :> ISQ::duration;
		in blackoutDuration :> ISQ::duration;
		return availability : RatioValue = 1 - blackoutDuration / missionDuration;
	}

	calc def CombineIndependentErrors {
		doc /* Combines three independent position errors with the root sum square. */
		in firstError :> ISQ::length;
		in secondError :> ISQ::length;
		in thirdError :> ISQ::length;
		return combinedError :> ISQ::length = (firstError^2 + secondError^2 + thirdError^2)^(1/2);
	}
}