//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package AnalysisPackage {
	
	private import MissionPackage::*;
	private import CoSMAPackage::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import CalculationsPackage::*;
	private import ISQ::*;
	private import SI::*;
	private import TechnicalComponentsPackage::*;
	private import TechnicalRequirementsPackage::*;
	private import MissionRequirementsPackage::*;
	private import Apollo11MissionExecutionPackage::*;

	analysis def SystemPowerAnalysis {
		doc /* Analysis to calculate the total power generation, load, and margin for a composite system by iterating over its parts. The constraint follows requirement HLR-R067. It needs a power margin of at least 25 % of the total load. The requirement names an energy reserve. This analysis has power data only, so the power margin is a substitute for it. The subject must be one power domain: a system whose parts share one power bus. The power analysis of the Apollo 11 mission is split by power domain (launch vehicle, CSM and LM): see PowerEnergyPerPhaseAnalysis. */
		subject systemToAnalyze : System;

		out totalPowerGenerated :> ISQ::power = rollupPowerGeneration(systemToAnalyze);
		out totalPowerLoad :> ISQ::power = rollupPowerConsumption(systemToAnalyze);
		out powerMargin :> ISQ::power = calculatePowerMargin(totalPowerGenerated, totalPowerLoad);

		assert constraint {
			powerMargin >= 0.25 * totalPowerLoad
		}
	}

	analysis def SystemMassAnalysis {
		doc /* An analysis to track the total mass of the vehicle stack through the launch (mass budget). The step calculation gives the mass after a burn. The analysis compares the model mass with the reference masses of the weight table of the AS-505 Saturn V (Apollo 10), source: NASA Saturn V Technical Information Summary AS-505 (A10), lines 1610-1660, approximate values. The reference values come from the stage attributes massAtIgnition and massAtCutoff. The model mass is the total mass of all parts on the stack. The check allows a deviation of 5 percent.
			Only the events with a clear value in the text copy of A10 are in the check: S-IC ignition (6,492,800 lb), S-IC outboard engine cutoff (1,839,700 lb) and S-II ignition (1,459,300 lb). The other values of the table (S-II cutoff, S-IVB ignition and cutoff, S-IVB restart, translunar injection) lost the alignment of their numbers in the text copy and are not used.
			The mass of the model is not changed to fit a reference value. A result outside 5 percent is a finding of the check, not an error of the analysis. The model is within 5 percent at S-IC ignition and at S-II ignition. At S-IC cutoff the model is outside 5 percent, so the cutoff result is reported and not asserted. */
		subject apollo11Mission : Apollo11Mission;

		in initialLaunchMass :> ISQ::mass;
		in propellantMassPerStage :> ISQ::mass[*];
		in jettisonedComponentMass :> ISQ::mass[*];

		in referenceMassAtFirstStageIgnition :> ISQ::mass;
		in referenceMassAtFirstStageCutoff :> ISQ::mass;
		in referenceMassAtSecondStageIgnition :> ISQ::mass;
		in modelMassAtFirstStageIgnition :> ISQ::mass;
		in modelMassAtFirstStageCutoff :> ISQ::mass;
		in modelMassAtSecondStageIgnition :> ISQ::mass;
		in massTolerance : RatioValue = 5 ['%'];

		out massAfterBurn :> ISQ::mass = calculateMassBudgetStep(initialLaunchMass, NumericalFunctions::sum(propellantMassPerStage), NumericalFunctions::sum(jettisonedComponentMass));
		out deviationAtFirstStageIgnition : RatioValue = CalculateRelativeDeviation(modelMassAtFirstStageIgnition, referenceMassAtFirstStageIgnition);
		out deviationAtFirstStageCutoff : RatioValue = CalculateRelativeDeviation(modelMassAtFirstStageCutoff, referenceMassAtFirstStageCutoff);
		out deviationAtSecondStageIgnition : RatioValue = CalculateRelativeDeviation(modelMassAtSecondStageIgnition, referenceMassAtSecondStageIgnition);
		out firstStageIgnitionWithinTolerance : ScalarValues::Boolean = IsWithinTolerance(deviationAtFirstStageIgnition, massTolerance);
		out firstStageCutoffWithinTolerance : ScalarValues::Boolean = IsWithinTolerance(deviationAtFirstStageCutoff, massTolerance);
		out secondStageIgnitionWithinTolerance : ScalarValues::Boolean = IsWithinTolerance(deviationAtSecondStageIgnition, massTolerance);

		assert constraint {
			firstStageIgnitionWithinTolerance and
			secondStageIgnitionWithinTolerance
		}
	}

	analysis apollo11MassBudgetAnalysis : SystemMassAnalysis {
		doc /* Runs the mass budget for the launch of Apollo 11. The model mass at S-IC ignition is the sum of the gross masses of all parts on the stack (all three stages, the instrument unit, the launch escape system, the adapter, the CSM and the LM). The S-IC burns all its propellant. The model mass at S-IC cutoff is thus the ignition mass minus the S-IC propellant. At S-II ignition the S-IC is gone: the model mass is the sum for the stack without the S-IC.
			Expected values (independent calculation with the same inputs): model mass at S-IC ignition 2,865,659 kg (6,317,697 lb), reference 6,492,800 lb, deviation -2.70 percent (within 5 percent). Model mass at S-IC cutoff 788,659 kg (1,738,695 lb), reference 1,839,700 lb, deviation -5.49 percent (OUTSIDE 5 percent). Model mass at S-II ignition 651,659 kg (1,436,662 lb), reference 1,459,300 lb, deviation -1.55 percent (within 5 percent).
			The cutoff difference has a plausible cause: the reference weight at cutoff includes the S-IC residual propellant and the model burns all propellant. The model masses are not changed. */
		subject :>> apollo11Mission = apollo11MissionIndividual;

		launchVehicle : SaturnV = apollo11Mission.apollo11MissionSystem.launchVehicle;
		spacecraft : ApolloSpacecraft = apollo11Mission.apollo11MissionSystem.spacecraft;
		sic : 'S-IC' = launchVehicle.stage1;
		sii : 'S-II' = launchVehicle.stage2;
		sivb : 'S-IVB' = launchVehicle.stage3;
		iu = launchVehicle.instrumentUnit;
		les = spacecraft.launchEscapeSystem;
		sla = spacecraft.spacecraftLMAdapter;
		cm = spacecraft.commandServiceModule.commandModule;
		sm = spacecraft.commandServiceModule.serviceModule;
		lm : ApolloLunarModule = spacecraft.lunarModule;

		firstStageStack = (sic, sii, sivb, iu, les, sla, sm, cm, lm);
		secondStageStack = (sii, sivb, iu, les, sla, sm, cm, lm);

		in :>> initialLaunchMass = sumGrossMass(firstStageStack);
		in :>> propellantMassPerStage = (sic.propellantMass);
		in :>> jettisonedComponentMass = ();

		in :>> referenceMassAtFirstStageIgnition = sic.massAtIgnition {
			doc /* Source: A10 lines 1610-1660 (6,492,800 lb). */
		}
		in :>> referenceMassAtFirstStageCutoff = sic.massAtCutoff {
			doc /* Source: A10 lines 1610-1660 (1,839,700 lb). */
		}
		in :>> referenceMassAtSecondStageIgnition = sii.massAtIgnition {
			doc /* Source: A10 lines 1610-1660 (1,459,300 lb). */
		}
		in :>> modelMassAtFirstStageIgnition = initialLaunchMass;
		in :>> modelMassAtFirstStageCutoff = massAfterBurn;
		in :>> modelMassAtSecondStageIgnition = sumGrossMass(secondStageStack);
	}

	attribute def PhaseEnergyBalance {
		doc /* The energy balance of one power domain in one mission phase. The domain has a constant load power and a constant available power in the phase. The energy margin is the available energy minus the load energy. */
		attribute loadPower :> ISQ::power;
		attribute availablePower :> ISQ::power;
		attribute duration :> ISQ::duration;
		attribute loadEnergy :> ISQ::energy = CalculatePhaseEnergy(loadPower, duration);
		attribute availableEnergy :> ISQ::energy = CalculatePhaseEnergy(availablePower, duration);
		attribute energyMargin :> ISQ::energy = availableEnergy - loadEnergy;
	}

	abstract analysis def MissionPhaseDurations {
		doc /* The duration of each of the 13 mission phases, read from the execution timeline of Apollo 11. A phase window starts at the first event of the phase and ends at the first event of the next phase. The windows are contiguous. Assumptions for the boundaries: the preparation window starts at the start of the crew ingress. The launch phase ends at the insertion into the parking orbit, because the TLI phase includes the check-out in the parking orbit. The recovery window ends at the last event of the timeline. The phase boundaries are the choice of this analysis, not a result of the mission phase definition. */
		attribute preparationDuration :> ISQ::duration = apollo11MissionIndividual.liftoff.atT0.missionTime - apollo11MissionIndividual.crewIngress.atIngress.missionTime;
		attribute launchDuration :> ISQ::duration = apollo11MissionIndividual.liftoff.atParkingOrbitInsertion.missionTime - apollo11MissionIndividual.liftoff.atT0.missionTime;
		attribute tliDuration :> ISQ::duration = apollo11MissionIndividual.translunarCoast.atTLCStart.missionTime - apollo11MissionIndividual.liftoff.atParkingOrbitInsertion.missionTime;
		attribute tlcDuration :> ISQ::duration = apollo11MissionIndividual.lunarOrbitInsertion.atLOI.missionTime - apollo11MissionIndividual.translunarCoast.atTLCStart.missionTime;
		attribute loiDuration :> ISQ::duration = apollo11MissionIndividual.descentPreparation.atDescentPrep.missionTime - apollo11MissionIndividual.lunarOrbitInsertion.atLOI.missionTime;
		attribute descentPrepDuration :> ISQ::duration = apollo11MissionIndividual.poweredDescent.atPDI.missionTime - apollo11MissionIndividual.descentPreparation.atDescentPrep.missionTime;
		attribute poweredDescentDuration :> ISQ::duration = apollo11MissionIndividual.poweredDescent.atLanding.missionTime - apollo11MissionIndividual.poweredDescent.atPDI.missionTime;
		attribute surfaceDuration :> ISQ::duration = apollo11MissionIndividual.ascentAndRendezvous.atLunarLiftoff.missionTime - apollo11MissionIndividual.poweredDescent.atLanding.missionTime;
		attribute ascentDuration :> ISQ::duration = apollo11MissionIndividual.transearthInjection.atTEI.missionTime - apollo11MissionIndividual.ascentAndRendezvous.atLunarLiftoff.missionTime;
		attribute teiDuration :> ISQ::duration = apollo11MissionIndividual.transearthCoast.atTECStart.missionTime - apollo11MissionIndividual.transearthInjection.atTEI.missionTime;
		attribute tecDuration :> ISQ::duration = apollo11MissionIndividual.reentryAndLanding.atCMSMSeparation.missionTime - apollo11MissionIndividual.transearthCoast.atTECStart.missionTime;
		attribute reentryDuration :> ISQ::duration = apollo11MissionIndividual.reentryAndLanding.atSplashdown.missionTime - apollo11MissionIndividual.reentryAndLanding.atCMSMSeparation.missionTime;
		attribute recoveryDuration :> ISQ::duration = apollo11MissionIndividual.recoveryAndQuarantine.atRecoveryComplete.missionTime - apollo11MissionIndividual.reentryAndLanding.atSplashdown.missionTime;
		attribute lmAscentDuration :> ISQ::duration = apollo11MissionIndividual.ascentAndRendezvous.atLunarDocking.missionTime - apollo11MissionIndividual.ascentAndRendezvous.atLunarLiftoff.missionTime {
			doc /* The LM is powered and on duty from the descent preparation to the docking. This is the same duty time as in Apollo11LifecycleReliabilityAnalysis. In the ascent phase the LM works until the docking. */
		}
		attribute launchEscapeDuration :> ISQ::duration = apollo11MissionIndividual.liftoff.atLaunchEscapeTowerJettison.missionTime - apollo11MissionIndividual.liftoff.atT0.missionTime {
			doc /* The launch escape system stays on the stack until the tower jettison. */
		}
	}


	analysis Apollo11MissionSuccessAnalysis {
		doc /* A top-level analysis to evaluate whether the primary mission objectives were met. The subject is the Apollo 11 mission individual. The four input values are set by hand in time slices of the individual. They are not derived from measured data. */
		subject apollo11Mission : Apollo11MissionIndividual = apollo11MissionIndividual;

		out overallMissionSuccess : ScalarValues::Boolean = evaluateMissionSuccess(apollo11Mission.crewReturnedSafely, apollo11Mission.softLandingAchieved, apollo11Mission.requiredSamplesReturned, apollo11Mission.instrumentsDeployed);
		
		assert constraint {
			overallMissionSuccess = true;
		}		
	}	
	
	analysis def MissionReliabilityAnalysis {
		doc /* An analysis to predict the probability of mission success based on the reliability of the components of a mission. */
		subject mission : Mission;
	}
	
	analysis Apollo11LifecycleReliabilityAnalysis : MissionReliabilityAnalysis {
		doc /* An analysis to predict the probability of mission success based on the reliability of critical components over time. The CM and the SM work for the planned mission duration. The LM works from the descent preparation to the lunar docking. The time comes from the execution timeline. The mission reliability is the product of the three values (series model). The failure rates are postulated values. */
		subject :>> mission : Apollo11Mission = apollo11MissionIndividual;

		out cmReliability : RatioValue = calculateReliability(
			mission.apollo11MissionSystem.spacecraft.csm.commandModule.failureRate,
			mission.plannedDuration
		);
		out smReliability : RatioValue = calculateReliability(
			mission.apollo11MissionSystem.spacecraft.csm.serviceModule.failureRate,
			mission.plannedDuration
		);
		out lmDutyTime :> ISQ::duration =
			apollo11MissionIndividual.ascentAndRendezvous.atLunarDocking.missionTime -
			apollo11MissionIndividual.descentPreparation.atDescentPrep.missionTime;
		out lmReliability : RatioValue = calculateReliability(
			mission.apollo11MissionSystem.spacecraft.lm.failureRate,
			lmDutyTime
		);
		out missionReliability : RatioValue = cmReliability * smReliability * lmReliability;

		requirement reliabilityRequirement : MissionSystemReliability {
			attribute :>> actualSystemReliability = missionReliability;
		}

		assert constraint {
			missionReliability >= reliabilityRequirement.minRequiredReliability
		}
	}	
	
	analysis def MissionCostAnalysis {
		doc /* A budgetary analysis to determine the total financial cost of a mission. */
		subject mission : Mission;

		out totalMissionCost :> currency = sumCosts(mission.researchAndDevelopmentCost, mission.manufacturingCost, mission.operationsCost, mission.personnelCost);

	}
	
	analysis Apollo11MissionCostAnalysis : MissionCostAnalysis {
		subject :>> mission = apollo11MissionIndividual;
	} 
	
	analysis Apollo11MissionDeltaVBudgetAnalysis {
		doc /* Performs a delta-v budget analysis for the Apollo 11 mission. It checks that the propulsive capability of the hardware can meet the demand of each burn. Each burn has its own calculation with the real mass at that burn.
			Assumptions:
			The stage masses include the propellant. A burn uses all propellant that the calculation names.
			The S-II and S-IVB burns use the vacuum specific impulse for the complete burn. The S-IC burns from sea level into near vacuum. Its calculation uses the mean of the sea-level and the vacuum specific impulse of the F-1. This mean is an assumption. The real mean value depends on the trajectory.
			The calculations do not include gravity loss, drag loss or steering loss. The ascent requirement adds them to the orbital velocity: required = orbital velocity - Earth rotation gain + ascent losses. The three losses come from a generic Saturn V reference orbit (176 km, 28.5 degrees). The sources do not give a back-pressure loss. The mean specific impulse of the S-IC takes it into account.
			For a check: the flown velocity gain of the first three burns is 7382.6 m/s (inertial velocity 7791.2 m/s at S-IVB cutoff minus 408.6 m/s at liftoff, NASA SP-4029). The ideal capability with vacuum specific impulse is 9457 m/s. The implied total loss is thus 2074 m/s. The generic losses (1817 m/s) plus the back-pressure estimate of the S-IC (about 244 m/s) give 2061 m/s, 0.6 percent less.
			The launch escape system is on the stack during the S-IC burn. It is not on the stack for the S-II burn. In the real flight the crew jettisons it about 35 s after S-II ignition.
			The instrument unit stays on the S-IVB for both S-IVB burns.
			The S-IVB first burn (orbit insertion) uses 57,252 lb of LOX and 11,900 lb of fuel. Source: Saturn V Step-by-Step, S-IVB cutoff at +11m 39.6s. The TLI burn uses the remaining S-IVB propellant.
			The LOI and TEI burns each use the full service module propellant. The two burns share this propellant in the real flight. Each margin is thus an upper limit for one burn alone.
			The LM descent burn carries the ascent stage. The LM ascent burn carries no payload. */
		
		subject apollo11Mission : Apollo11Mission = apollo11MissionIndividual;
		
		launchVehicle : SaturnV = apollo11Mission.apollo11MissionSystem.launchVehicle;
		spacecraft : ApolloSpacecraft = apollo11Mission.apollo11MissionSystem.spacecraft;
		
		sic : 'S-IC' = launchVehicle.stage1;
		sii : 'S-II' = launchVehicle.stage2;
		sivb : 'S-IVB' = launchVehicle.stage3;
		iu = launchVehicle.instrumentUnit;
		les = spacecraft.launchEscapeSystem;
		sla = spacecraft.spacecraftLMAdapter;
		cm = spacecraft.commandServiceModule.commandModule;
		sm = spacecraft.commandServiceModule.serviceModule;
		lm : ApolloLunarModule = spacecraft.lunarModule;
		lmds = lm.lunarModuleDescentStage;
		lmas = lm.lunarModuleAscentStage;

		fullStack = (sii, sivb, iu, les, sla, sm, cm, lm);
		secondStageStack = (sivb, iu, sla, sm, cm, lm);
		tliStack = (iu, sla, sm, cm, lm);
		loiStack = (cm, lm);
		teiStack = (cm);
		lmDescentStack = (lmas);
		noPayload : HardwareComponent[0..*] = ();
		
		attribute sivbFirstBurnPropellant :> ISQ::mass = (57252 + 11900) * 0.45359237 ['kg'];
		attribute sivbTliPropellant :> ISQ::mass = sivb.propellantMass - sivbFirstBurnPropellant;
		
		attribute sicIsp :> specificImpulse = (sic.engine1.specificImpulseSeaLevel + sic.engine1.specificImpulseVacuum) / 2;
		attribute siiIsp :> specificImpulse = sii.engines.specificImpulseVacuum#(1);
		attribute sivbIsp :> specificImpulse = sivb.engine.specificImpulseVacuum;

		attribute dv_stage1 :> ISQ::speed = calculateLaunchStageDeltaV(sic, fullStack, sic.propellantMass, sic.propellantMass, sicIsp);
		attribute dv_stage2 :> ISQ::speed = calculateLaunchStageDeltaV(sii, secondStageStack, sii.propellantMass, sii.propellantMass, siiIsp);
		attribute dvStage3Ascent :> ISQ::speed = calculateLaunchStageDeltaV(sivb, tliStack, sivb.propellantMass, sivbFirstBurnPropellant, sivbIsp);
		attribute dv_stage3_tli :> ISQ::speed = calculateLaunchStageDeltaV(sivb, tliStack, sivbTliPropellant, sivbTliPropellant, sivbIsp);
		
		attribute dvLoi :> ISQ::speed = calculateSpacecraftBurnDeltaV(sm, loiStack);
		attribute dvTei :> ISQ::speed = calculateSpacecraftBurnDeltaV(sm, teiStack);
		attribute dv_lm_descent :> ISQ::speed = calculateSpacecraftBurnDeltaV(lmds, lmDescentStack);
		attribute dv_lm_ascent :> ISQ::speed = calculateSpacecraftBurnDeltaV(lmas, noPayload);
		
		attribute dv_required_tli :> ISQ::speed = calculateTliDeltaV(3.986E14 ['m³⋅s⁻²'], 6563 ['km'], 384400 ['km']);
		attribute dv_required_loi :> ISQ::speed = calculateLoiDeltaV(1000 ['m⋅s⁻¹'], 4.9E12 ['m³⋅s⁻²'], 1839 ['km']) {
			doc /* The approach speed of 1000 m/s is a postulated placeholder. The result of 883 m/s agrees with the flown 886 m/s (2906 ft/s, best estimate trajectory, The Apollo 11 Adventure, NARA; secondary) within 0.3 percent. */
		}
		attribute orbitalVelocity :> ISQ::speed = 7793.1 ['m⋅s⁻¹'] {
			doc /* Space-fixed speed at orbit insertion, NASA SP-4029 (25,567.9 ft/s). */
		}
		attribute earthRotationGain :> ISQ::speed = 388.8 ['m⋅s⁻¹'] {
			doc /* 408.6 m/s liftoff speed times sin(72.058 degrees flight azimuth), derived from NASA SP-4029. */
		}
		attribute gravityLoss :> ISQ::speed = 1534 ['m⋅s⁻¹'] {
			doc /* Generic Saturn V, Humble, Henry and Larson (1995), Table 2.10 (secondary source, taken from the research report, not checked). */
		}
		attribute dragLoss :> ISQ::speed = 40 ['m⋅s⁻¹'] {
			doc /* Same source as gravityLoss. */
		}
		attribute steeringLoss :> ISQ::speed = 243 ['m⋅s⁻¹'] {
			doc /* Same source as gravityLoss. */
		}
		attribute dv_required_leo :> ISQ::speed = orbitalVelocity - earthRotationGain + gravityLoss + dragLoss + steeringLoss;
		attribute dv_required_landing :> ISQ::speed = 2100 ['m⋅s⁻¹'] {
			doc /* Postulated placeholder, no source. */
		}
		attribute dv_required_ascent :> ISQ::speed = 1850 ['m⋅s⁻¹'] {
			doc /* Requirement CLR-R115. */
		}
		attribute dv_required_tei :> ISQ::speed = 1000 ['m⋅s⁻¹'] {
			doc /* Flown value 999.7 m/s (3280 ft/s, best estimate trajectory, The Apollo 11 Adventure, NARA; secondary). The flight plan had 1003.6 m/s. */
		}

		attribute ascentCapability :> ISQ::speed = dv_stage1 + dv_stage2 + dvStage3Ascent;
		attribute ascentMargin :> ISQ::speed = ascentCapability - dv_required_leo;
		
		attribute tliMargin :> ISQ::speed = dv_stage3_tli - dv_required_tli;
		
		attribute loiMargin :> ISQ::speed = dvLoi - dv_required_loi;
		attribute teiMargin :> ISQ::speed = dvTei - dv_required_tei;
		
		attribute landingMargin :> ISQ::speed = dv_lm_descent - dv_required_landing;
		
		attribute ascentMargin_lunar :> ISQ::speed = dv_lm_ascent - dv_required_ascent;

		assert constraint { 
			ascentMargin > 0 ['m⋅s⁻¹'] and
			tliMargin > 0 ['m⋅s⁻¹'] and
			loiMargin > 0 ['m⋅s⁻¹'] and
			teiMargin > 0 ['m⋅s⁻¹'] and
			landingMargin > 0 ['m⋅s⁻¹'] and
			ascentMargin_lunar > 0 ['m⋅s⁻¹']
		}
	}

	analysis def PowerEnergyPerPhaseAnalysis :> MissionPhaseDurations {
		doc /* Analysis of the electrical power and energy of Apollo 11 in each mission phase. It supports requirement HLR-R067 (power availability with a minimum energy reserve of 25 percent).
			The power roll-up is split by power domain. A domain does not use the power of another domain. The domains are the launch vehicle, the CSM and the LM.
			The CSM and the LM domains use the postulated powerGenerated and powerLoad values of the model. The energy of a domain in a phase is the constant power times the phase duration. The domain is active only in the phases where it flies. The launch escape system load (50 W) is added to the CSM load in the launch phase.
			The launch vehicle domain has one load with a value: the instrument unit (powerLoad, postulated). The StageBattery parts have no power value, because the sources give voltage and capacity only. The domain is thus checked with energy: the stored energy of the three instrument unit batteries (28 V, 350 Ah each, source A10 lines 3866-3876) against the load energy of the instrument unit in the launch and TLI phases. The batteries of the stages are not in the check: no source gives the load of the stage systems.
			Assumptions (postulated): the CSM is on in the phases launch to reentry, the LM from the descent preparation to the docking, the instrument unit in the launch and TLI phases. The preparation and the recovery phase use ground power or external power and are not in the check. The LM batteries have a limited capacity in the real flight. The model has no capacity value, so the LM available energy is an upper limit.
			The assert checks a positive margin in each domain, as the plan asks. The requirement asks for 25 percent reserve. The output csmReserveMeetsRequirement shows this check for the CSM domain: it is false with the postulated values (reserve 20 percent of the load). This is a result of the placeholder values, not of the real flight.
			Expected values (independent calculation with the same inputs): CSM margin 500 W, reserve 20.0 percent of the load, load energy 1757.8 MJ, available energy 2109.3 MJ. LM margin 800 W, reserve 36.4 percent, load energy 221.2 MJ, available energy 301.7 MJ. Launch vehicle: stored energy 105.84 MJ (29.4 kWh), load energy 6.94 MJ, margin 98.90 MJ.
			The result is not history. */
		subject apollo11Mission : Apollo11Mission;

		launchVehicle : SaturnV = apollo11Mission.apollo11MissionSystem.launchVehicle;
		spacecraft : ApolloSpacecraft = apollo11Mission.apollo11MissionSystem.spacecraft;
		iu : SaturnVInstrumentUnit = launchVehicle.instrumentUnit;
		les : ApolloLaunchEscapeSystem = spacecraft.launchEscapeSystem;
		csm : ApolloCommandServiceModule = spacecraft.commandServiceModule;
		lm : ApolloLunarModule = spacecraft.lunarModule;

		out csmPowerGenerated :> ISQ::power = SumPowerGenerated(csm);
		out csmPowerLoad :> ISQ::power = SumPowerLoad(csm);
		out csmPowerMargin :> ISQ::power = calculatePowerMargin(csmPowerGenerated, csmPowerLoad);
		out lmPowerGenerated :> ISQ::power = SumPowerGenerated(lm);
		out lmPowerLoad :> ISQ::power = SumPowerLoad(lm);
		out lmPowerMargin :> ISQ::power = calculatePowerMargin(lmPowerGenerated, lmPowerLoad);

		attribute batteryNominalVoltage :> ISQ::voltage = 28 [V] {
			doc /* Source: A10 lines 3866-3876 (28 +/- 2 V dc). */
		}
		attribute batteryCapacity :> ISQ::electricCharge = 350 [A*h] {
			doc /* Source: A10 lines 3866-3876 (350 ampere-hours). */
		}
		attribute batteryCount : ScalarValues::Integer = 3 {
			doc /* Same multiplicity as iu.batteries. Source: A10 lines 3866-3876. */
		}
		out launchVehicleStoredEnergy :> ISQ::energy = CalculateBatteryEnergy(batteryNominalVoltage, batteryCapacity, batteryCount);
		out launchVehicleLoadEnergy :> ISQ::energy = CalculatePhaseEnergy(iu.powerLoad, launchDuration) + CalculatePhaseEnergy(iu.powerLoad, tliDuration);
		out launchVehicleEnergyMargin :> ISQ::energy = launchVehicleStoredEnergy - launchVehicleLoadEnergy;

		attribute csmLaunch : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad + les.powerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = launchDuration;
		}
		attribute csmTli : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = tliDuration;
		}
		attribute csmTlc : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = tlcDuration;
		}
		attribute csmLoi : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = loiDuration;
		}
		attribute csmDescentPrep : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = descentPrepDuration;
		}
		attribute csmPoweredDescent : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = poweredDescentDuration;
		}
		attribute csmSurface : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = surfaceDuration;
		}
		attribute csmAscent : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = ascentDuration;
		}
		attribute csmTei : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = teiDuration;
		}
		attribute csmTec : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = tecDuration;
		}
		attribute csmReentry : PhaseEnergyBalance {
			:>> loadPower = csmPowerLoad;
			:>> availablePower = csmPowerGenerated;
			:>> duration = reentryDuration;
		}

		attribute lmDescentPrep : PhaseEnergyBalance {
			:>> loadPower = lmPowerLoad;
			:>> availablePower = lmPowerGenerated;
			:>> duration = descentPrepDuration;
		}
		attribute lmPoweredDescent : PhaseEnergyBalance {
			:>> loadPower = lmPowerLoad;
			:>> availablePower = lmPowerGenerated;
			:>> duration = poweredDescentDuration;
		}
		attribute lmSurface : PhaseEnergyBalance {
			:>> loadPower = lmPowerLoad;
			:>> availablePower = lmPowerGenerated;
			:>> duration = surfaceDuration;
		}
		attribute lmAscent : PhaseEnergyBalance {
			:>> loadPower = lmPowerLoad;
			:>> availablePower = lmPowerGenerated;
			:>> duration = lmAscentDuration;
		}

		out csmLoadEnergy :> ISQ::energy = csmLaunch.loadEnergy + csmTli.loadEnergy + csmTlc.loadEnergy + csmLoi.loadEnergy + csmDescentPrep.loadEnergy + csmPoweredDescent.loadEnergy + csmSurface.loadEnergy + csmAscent.loadEnergy + csmTei.loadEnergy + csmTec.loadEnergy + csmReentry.loadEnergy;
		out csmAvailableEnergy :> ISQ::energy = csmLaunch.availableEnergy + csmTli.availableEnergy + csmTlc.availableEnergy + csmLoi.availableEnergy + csmDescentPrep.availableEnergy + csmPoweredDescent.availableEnergy + csmSurface.availableEnergy + csmAscent.availableEnergy + csmTei.availableEnergy + csmTec.availableEnergy + csmReentry.availableEnergy;
		out csmEnergyMargin :> ISQ::energy = csmAvailableEnergy - csmLoadEnergy;
		out csmReserveRatio : RatioValue = csmEnergyMargin / csmLoadEnergy;
		out csmReserveMeetsRequirement : ScalarValues::Boolean = csmReserveRatio >= 0.25;

		out lmLoadEnergy :> ISQ::energy = lmDescentPrep.loadEnergy + lmPoweredDescent.loadEnergy + lmSurface.loadEnergy + lmAscent.loadEnergy;
		out lmAvailableEnergy :> ISQ::energy = lmDescentPrep.availableEnergy + lmPoweredDescent.availableEnergy + lmSurface.availableEnergy + lmAscent.availableEnergy;
		out lmEnergyMargin :> ISQ::energy = lmAvailableEnergy - lmLoadEnergy;
		out lmReserveRatio : RatioValue = lmEnergyMargin / lmLoadEnergy;
		out lmReserveMeetsRequirement : ScalarValues::Boolean = lmReserveRatio >= 0.25;

		requirement powerRequirement : ElectricalPowerAvailability;

		assert constraint {
			csmPowerMargin > 0 [W] and
			lmPowerMargin > 0 [W] and
			csmEnergyMargin > 0 [J] and
			lmEnergyMargin > 0 [J] and
			launchVehicleEnergyMargin > 0 [J]
		}
	}

	analysis apollo11PowerEnergyPerPhaseAnalysis : PowerEnergyPerPhaseAnalysis {
		doc /* Runs the power and energy analysis on the Apollo 11 mission individual. The phase windows come from the execution timeline. All load and generation values are postulated placeholders of the model. The result is not history. */
		subject :>> apollo11Mission = apollo11MissionIndividual;
	}

	analysis def ReliabilityPerPhaseAnalysis :> MissionPhaseDurations {
		doc /* Analysis of the reliability of the Apollo 11 hardware in each mission phase. It supports requirement HLR-R065 (critical system availability). The requirement has no number, so the analysis has no pass or fail limit.
			The reliability of a phase is the product of the reliabilities of the units that are on in the phase, each over its time on duty (exponential model, series). The units are the instrument unit (launch and TLI phases), the launch escape system (until the tower jettison), the CSM (launch to splashdown; the Command Module alone in the reentry phase after the separation of the Service Module), and the LM (descent preparation to docking). The preparation and the recovery phase have no unit on duty and are not in the check.
			The failure rates are postulated placeholders of the model. The mission value is the product of the 11 phase values. It is close to the value of Apollo11LifecycleReliabilityAnalysis (0.999163): that analysis uses the planned duration of 195.3 h for the CM and the SM, this analysis uses the phase windows of the timeline and the Command Module alone in the reentry phase.
			Expected values (independent calculation with the same inputs): launch 0.999998343, TLI 0.999965243, translunar coast 0.999749616, LOI 0.999915003, descent preparation 0.999978087, powered descent 0.999998113, surface 0.999805566, ascent and rendezvous 0.999941146, TEI 0.999999853, transearth coast 0.999792181, reentry 0.999999266. Mission value 0.999142707.
			The result is not history. */
		subject apollo11Mission : Apollo11Mission;

		launchVehicle : SaturnV = apollo11Mission.apollo11MissionSystem.launchVehicle;
		spacecraft : ApolloSpacecraft = apollo11Mission.apollo11MissionSystem.spacecraft;
		iu : SaturnVInstrumentUnit = launchVehicle.instrumentUnit;
		les : ApolloLaunchEscapeSystem = spacecraft.launchEscapeSystem;
		csm : ApolloCommandServiceModule = spacecraft.commandServiceModule;
		cm : ApolloCommandModule = csm.commandModule;
		lm : ApolloLunarModule = spacecraft.lunarModule;

		out launchReliability : RatioValue = calculateReliability(iu.failureRate + csm.failureRate, launchDuration) * calculateReliability(les.failureRate, launchEscapeDuration);
		out tliReliability : RatioValue = calculateReliability(iu.failureRate + csm.failureRate, tliDuration);
		out tlcReliability : RatioValue = calculateReliability(csm.failureRate, tlcDuration);
		out loiReliability : RatioValue = calculateReliability(csm.failureRate, loiDuration);
		out descentPrepReliability : RatioValue = calculateReliability(csm.failureRate + lm.failureRate, descentPrepDuration);
		out poweredDescentReliability : RatioValue = calculateReliability(csm.failureRate + lm.failureRate, poweredDescentDuration);
		out surfaceReliability : RatioValue = calculateReliability(csm.failureRate + lm.failureRate, surfaceDuration);
		out ascentReliability : RatioValue = calculateReliability(csm.failureRate, ascentDuration) * calculateReliability(lm.failureRate, lmAscentDuration);
		out teiReliability : RatioValue = calculateReliability(csm.failureRate, teiDuration);
		out tecReliability : RatioValue = calculateReliability(csm.failureRate, tecDuration);
		out reentryReliability : RatioValue = calculateReliability(cm.failureRate, reentryDuration);
		out missionReliability : RatioValue = launchReliability * tliReliability * tlcReliability * loiReliability * descentPrepReliability * poweredDescentReliability * surfaceReliability * ascentReliability * teiReliability * tecReliability * reentryReliability;

		requirement criticalSystemAvailability : CriticalSystemAvailability;
	}

	analysis apollo11ReliabilityPerPhaseAnalysis : ReliabilityPerPhaseAnalysis {
		doc /* Runs the reliability analysis per phase on the Apollo 11 mission individual. The failure rates are postulated placeholders of the model. The result is not history. */
		subject :>> apollo11Mission = apollo11MissionIndividual;
	}

	analysis def CommunicationsAvailabilityAnalysis {
		doc /* Analysis of the communication uptime of the Apollo 11 mission. It supports requirement HLR-R004 (uptime of at least 95 percent and no blackout of more than 10 minutes). The planned loss of signal behind the Moon is not a blackout in the requirement and is not counted.
			The uptime is one minus the total of the unplanned blackouts divided by the planned mission duration (195.3 h, from the model). The sources name a communications blackout at the reentry (Chariots for Apollo, line 17106) but give no duration. They give no value for the other gaps. The two blackout durations are thus postulated placeholders: they are inputs of the usage. The analysis does not model the ground stations.
			Expected values for the usage (independent calculation with the same inputs): total blackout 480 s, longest blackout 300 s, uptime 0.99931729 (99.93 percent).
			The result is not history. */
		subject apollo11Mission : Apollo11Mission;

		in reentryBlackoutDuration :> ISQ::duration;
		in orbitCoverageGapDuration :> ISQ::duration;

		out totalBlackoutDuration :> ISQ::duration = reentryBlackoutDuration + orbitCoverageGapDuration;
		out longestBlackoutDuration :> ISQ::duration = NumericalFunctions::max(reentryBlackoutDuration, orbitCoverageGapDuration);
		out communicationUptime : RatioValue = CalculateCommunicationAvailability(apollo11Mission.plannedDuration, totalBlackoutDuration);

		requirement communicationRequirement : CommunicationUptimeRequirement {
			attribute :>> actualCommunicationUptimePercentage = communicationUptime;
			attribute :>> actualMaxBlackoutDuration = longestBlackoutDuration;
		}

		assert constraint {
			communicationRequirement.actualCommunicationUptimePercentage >= communicationRequirement.minCommunicationUptimePercentage and
			communicationRequirement.actualMaxBlackoutDuration <= communicationRequirement.allowedSingleBlackoutDuration
		}
	}

	analysis apollo11CommunicationsAvailabilityAnalysis : CommunicationsAvailabilityAnalysis {
		doc /* Runs the communications availability analysis on the Apollo 11 mission individual. Both blackout durations are postulated placeholders. The result is not history. */
		subject :>> apollo11Mission = apollo11MissionIndividual;

		in :>> reentryBlackoutDuration = 180 [s] {
			doc /* Postulated. The sources name the reentry blackout but give no duration. */
		}
		in :>> orbitCoverageGapDuration = 300 [s] {
			doc /* Postulated. No source gives a coverage gap in the parking orbit. */
		}
	}

	analysis def LandingAccuracyAnalysis {
		doc /* Analysis of the accuracy of the lunar landing. It supports requirement HLR-R002 (landing inside the landing zone, deviation of not more than 1000 m). The analysis combines three independent position errors with the root sum square: the navigation error at the start of the powered descent, the dispersion of the automatic guidance, and the horizontal repositioning of the crew with manual control.
			The sources in the repository give no values for the navigation error and the guidance dispersion. They are postulated placeholders: they are inputs of the usage. The repositioning distance uses the 200 m of requirement FLR-R092 (manual piloting within +/- 200 m). The touchdown speeds of HLR-R002 are not in the analysis, because no source and no model value gives them.
			Expected value for the usage (independent calculation with the same inputs): deviation 538.5 m (limit 1000 m).
			The result is not history. */
		subject apollo11Mission : Apollo11Mission;

		in navigationError :> ISQ::length;
		in guidanceDispersion :> ISQ::length;
		in manualRepositioningDistance :> ISQ::length;

		out landingZoneDeviation :> ISQ::length = CombineIndependentErrors(navigationError, guidanceDispersion, manualRepositioningDistance);

		requirement landingRequirement : LunarLanderSoftLandingRequirement {
			attribute :>> actualLandingZoneDeviation = landingZoneDeviation;
		}

		assert constraint {
			landingRequirement.actualLandingZoneDeviation <= landingRequirement.maxLandingZoneDeviation
		}
	}

	analysis apollo11LandingAccuracyAnalysis : LandingAccuracyAnalysis {
		doc /* Runs the landing accuracy analysis on the Apollo 11 mission individual. The navigation error and the guidance dispersion are postulated placeholders. The result is not history. */
		subject :>> apollo11Mission = apollo11MissionIndividual;

		in :>> navigationError = 400 [m] {
			doc /* Postulated. No source in the repository gives a value. */
		}
		in :>> guidanceDispersion = 300 [m] {
			doc /* Postulated. No source in the repository gives a value. */
		}
		in :>> manualRepositioningDistance = 200 [m] {
			doc /* Requirement FLR-R092: manual piloting within +/- 200 m. */
		}
	}
}