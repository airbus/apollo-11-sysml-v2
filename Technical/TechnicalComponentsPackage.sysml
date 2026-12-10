//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package TechnicalComponentsPackage {

	private import CoSMAPackage::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import ShapeItems::*;
	private import SI::*;
	private import LogicalComponentsPackage::*;
	private import TechnicalPortsPackage::*;

	abstract part def PropelledSpacecraft :> FuelledComponent {
		attribute maxThrust :> ISQ::force;
		attribute specificImpulse :> CoSMAQuantitiesAndUnitsPackage::specificImpulse;
	}

	abstract part def FuelledComponent :> HardwareComponent {
		attribute propellantMass :> ISQ::mass;
		attribute dryMass :> ISQ::mass;
		attribute :>> mass = dryMass + propellantMass;
	}

	abstract part def RocketEngine :> HardwareComponent {
		doc /* An abstract representation of a rocket engine, defining its core performance attributes. A value is set only if a source gives it. The engine mass is inside the dry mass of the stage that carries the engine. */
		attribute thrustSeaLevel :> ISQ::force;
		attribute thrustVacuum :> ISQ::force;
		attribute specificImpulseSeaLevel :> CoSMAQuantitiesAndUnitsPackage::specificImpulse;
		attribute specificImpulseVacuum :> CoSMAQuantitiesAndUnitsPackage::specificImpulse;
		attribute mixtureRatio : RatioValue; // Mass flow of the oxidizer divided by the mass flow of the fuel.
	}

	abstract part def RocketStage :> FuelledComponent {
		doc /* An abstract representation of a single stage of a rocket, containing engines and propellant.
			The stage thrust values are the sums of the engine values. The sea-level sum has a meaning only if all engines have a sea-level value. The J-2 engine has none.
			The attributes massAtIgnition and massAtCutoff are the total mass of the vehicle (this stage and everything above it) at ignition and at cutoff of the stage. They are not the mass of the stage alone. The attribute burnTime is the nominal burn time of the first burn. */
		part engines[1..*] ordered : RocketEngine;
		attribute burnTime :> ISQ::time;
		attribute thrustSeaLevel :> ISQ::force = NumericalFunctions::sum(engines.thrustSeaLevel);
		attribute thrustVacuum :> ISQ::force = NumericalFunctions::sum(engines.thrustVacuum);
		attribute diameter :> ISQ::length;
		attribute length :> ISQ::length;
		attribute massAtIgnition :> ISQ::mass;
		attribute massAtCutoff :> ISQ::mass;
	}

	abstract part def MultistageRocket :> System {
		doc /* An abstract representation of a rocket composed of multiple stages. */
		part stages[1..*] ordered : RocketStage;
	}

	abstract part def SolidRocketMotorSet :> HardwareComponent {
		doc /* A set of identical solid-propellant rocket motors on one stage. The set has no mass value, because the mass of the motors is inside the dry mass of the stage. */
		attribute motorCount : ScalarValues::Integer;
		attribute thrustEach :> ISQ::force;
		attribute burnTime :> ISQ::time;
	}

	part def RetroRocketSet :> SolidRocketMotorSet {
		doc /* Solid-propellant rockets that push a spent stage away from the stack after separation. */
	}

	part def UllageRocketSet :> SolidRocketMotorSet {
		doc /* Solid-propellant rockets that give a small acceleration to the stack. The acceleration settles the liquid propellants at the bottom of the tanks before an engine start. */
	}

	part def Interstage :> HardwareComponent {
		doc /* A conical or cylindrical structure between two stages. It carries the loads between the stages. It stays with the upper stage or the lower stage when the stages separate. No source in the repo gives its mass. The model sets no mass value, because the mass may be inside a stage dry mass. */
	}

	part def AuxiliaryPropulsionModule :> HardwareComponent {
		doc /* One module of the S-IVB Auxiliary Propulsion System. It has hypergolic attitude control engines and one ullage engine. The S-IVB has two modules, 180 degrees apart, on the aft end of the stage. Source: A10 lines 3383-3389. */
		attribute attitudeEngineCount : ScalarValues::Integer = 3;
		attribute attitudeEngineThrust :> ISQ::force = 150 [USCustomaryUnits::lbf];
		attribute ullageEngineCount : ScalarValues::Integer = 1;
		attribute ullageEngineThrust :> ISQ::force = 70 [USCustomaryUnits::lbf];
	}

	part def StageBattery :> PowerProvider {
		doc /* A silver-zinc primary battery of a launch vehicle stage or of the instrument unit. The battery has no mass value, because its weight is inside the dry mass of the stage. The battery has no power value: the sources give nominal voltage and capacity, not power. The default powerGenerated of 0 W means 'no value', not 'no power'. */
	}

	part def EmergencyDetectionSystem :> HardwareComponent {
		doc /* The part of the Emergency Detection System that is in the instrument unit. It senses conditions that can cause a launch vehicle failure during the boost phase. It has triple redundant sensors and majority voting logic for automatic aborts. Source: A10 lines 718-735 and line 3642. */
	}

	part def LaunchEscapeMotor :> HardwareComponent {
		doc /* A solid-propellant motor of the Launch Escape System. The system has three such motors: the launch escape motor, the pitch control motor and the tower jettison motor. Source: A10 lines 3980-3982. No source in the repo gives thrust or mass of the single motors. */
	}

	part def SaturnVInstrumentUnit :> HardwareComponent, PowerConsumer {
		doc /* The 'brain' of the Saturn V, providing guidance and control during ascent. */
		attribute dryMass :> ISQ::mass = 1950 [kg];
		attribute :>> mass = dryMass;
		attribute :>> failureRate = 5E-6 [1/h];
		attribute :>> powerLoad = 450 [W];
		attribute diameter :> ISQ::length = 260 [USCustomaryUnits::'in']; // Source: A10 line 3613 (260 in, about 21.7 ft).
		attribute length :> ISQ::length = 36 [USCustomaryUnits::'in']; // Height of the cylinder. Source: A10 line 3613 (36 in, 3.0 ft in the A12 stage table).
		
		port stageControlPort : ControlPort;
		port payloadInterfacePort : PayloadInterfacePort;

		part emergencyDetectionSystem : EmergencyDetectionSystem;
		part batteries : StageBattery[3]; // Three batteries of about 165 lb each, 28 V, 350 Ah. Source: A10 lines 3866-3876. SBS (about line 1069) gives four batteries for the unit. The weight is inside the dry mass.
	}

	part def ApolloLaunchEscapeSystem :> HardwareComponent, PowerConsumer  {
		doc /* A solid-fueled rocket tower mounted atop the Command Module to pull it away from the launch vehicle in an emergency. */
		attribute :>> mass = 4170 [kg];
		attribute :>> powerLoad = 50 [W];
		attribute :>> failureRate = 1E-7 [1/h];
		
		port cmInterfacePort : ~LaunchEscapeSystemPort;

		part launchEscapeMotor : LaunchEscapeMotor;
		part pitchControlMotor : LaunchEscapeMotor;
		part towerJettisonMotor : LaunchEscapeMotor;
		// The system stays a HardwareComponent with one mass value of 4170 kg. No source gives dry mass and propellant mass of the motors, so the system is not a FuelledComponent.
	}

	part def ApolloCommandModule :> HardwareComponent, PowerConsumer {
		doc /* The conical crew cabin, control center, and reentry vehicle. */
		attribute :>> mass = 5840 [kg];
		attribute :>> powerLoad = 2000 [W];
		attribute :>> failureRate = 1.5E-6 [1/h];
		
		port umbilicalPort : ~UmbilicalPort;
		port dockingPort : DockingPort;	
		port lesInterfacePort : LaunchEscapeSystemPort;
	}

	part def ApolloServiceModule :> PropelledSpacecraft, PowerConsumer, PowerProvider {
		doc /* The primary support module for the Command Module, containing the main engine, power systems, and consumables. */
		attribute :>> dryMass = 6160 [kg];
		attribute :>> propellantMass = 18440 [kg];
		attribute :>> maxThrust = 91 ['kN'];
		attribute :>> specificImpulse = 314 ['s'];
		attribute :>> powerGenerated = 3000 [W];
		attribute :>> powerLoad = 500 [W];
		attribute :>> failureRate = 2.0E-6 [1/h];		
		
		port umbilicalPort : UmbilicalPort;
		port slaInterfacePort : ~StagingPort;
	}

	part def ApolloCommandServiceModule :> HardwareComponent, PowerConsumer, PowerProvider {
		doc /* The combined Command and Service Module (CSM), which functions as the primary spacecraft for lunar transit and Earth return. The failure rate is the sum of the failure rates of the two modules (series model). */
		part commandModule : ApolloCommandModule;
		part serviceModule : ApolloServiceModule;
		
		attribute :>> mass = commandModule.mass + serviceModule.mass;
		attribute :>> failureRate = commandModule.failureRate + serviceModule.failureRate;
		attribute :>> powerGenerated = serviceModule.powerGenerated;
		attribute :>> powerLoad = commandModule.powerLoad + serviceModule.powerLoad;
		
		interface cmSMUmbilical : CSMInterface connect serviceModule.umbilicalPort to commandModule.umbilicalPort;
	}

	part def ApolloLunarModule :> HardwareComponent, PowerConsumer, PowerProvider {
		doc /* The two-stage vehicle that performed the lunar landing and ascent. The failure rate is the sum of the two stage failure rates (series model). */
		
		part lunarModuleDescentStage : LunarModuleDescentStage;
		part lunarModuleAscentStage : LunarModuleAscentStage;
		
		attribute :>> mass = lunarModuleDescentStage.mass + lunarModuleAscentStage.mass;
		attribute :>> failureRate = lunarModuleDescentStage.failureRate + lunarModuleAscentStage.failureRate;
		attribute :>> powerGenerated = lunarModuleDescentStage.powerGenerated + lunarModuleAscentStage.powerGenerated;
		attribute :>> powerLoad = lunarModuleDescentStage.powerLoad + lunarModuleAscentStage.powerLoad;
		
		interface lmInterstage : LMStagingInterface connect lunarModuleDescentStage.upperStagePort to lunarModuleAscentStage.lowerStagePort;
	}

	part def LunarModuleDescentStage :> PropelledSpacecraft, PowerConsumer, PowerProvider {
		doc /* The lower portion of the Lunar Module, used for the powered landing and as a launch platform for the ascent stage. */
		attribute :>> dryMass = 2100 [kg];
		attribute :>> propellantMass = 8250 [kg];
		attribute :>> maxThrust = 45 ['kN'];
		attribute :>> specificImpulse = 305 ['s'];
		attribute :>> powerGenerated = 1500 [W];
		attribute :>> powerLoad = 1000 [W];
		attribute :>> failureRate = 3.0E-6 [1/h];		
		
		port upperStagePort : LMStagingPort;
	}

	part def LunarModuleAscentStage :> PropelledSpacecraft, PowerConsumer, PowerProvider {
		doc /* The upper portion of the Lunar Module, which served as the crew cabin and ascent vehicle to leave the lunar surface. */
		attribute :>> dryMass = 2220 [kg];
		attribute :>> propellantMass = 2370 [kg];
		attribute :>> maxThrust = 16 ['kN'];
		attribute :>> specificImpulse = 311 ['s'];
		attribute :>> powerGenerated = 1500 [W];
		attribute :>> powerLoad = 1200 [W];
		attribute :>> failureRate = 2.5E-6 [1/h];		
		
		port lowerStagePort : ~LMStagingPort;
		port dockingPort : DockingPort;
	}

	part def ApolloSpacecraftLMAdapter :> HardwareComponent {
		doc /* A conical structure that housed the Lunar Module during launch and connected the Apollo spacecraft to the Saturn V. */
		attribute :>> mass = 1840 [kg];
		
		port launchVehicleInterfacePort : ~PayloadInterfacePort;
		port csmInterfacePort : StagingPort;
	}

	part def ApolloSpacecraft :> System, Spacecraft {
		doc /* The complete payload stack for the Apollo mission, including the CSM, LM, SLA, and Launch Escape System. */
		part launchEscapeSystem : ApolloLaunchEscapeSystem;
		part commandServiceModule : ApolloCommandServiceModule;
		part lunarModule : ApolloLunarModule;
		part spacecraftLMAdapter : ApolloSpacecraftLMAdapter;

		attribute :>> mass = launchEscapeSystem.mass + commandServiceModule.mass + lunarModule.mass + spacecraftLMAdapter.mass;

		interface cmLMDocking : DockingInterface connect commandServiceModule.commandModule.dockingPort to  lunarModule.lunarModuleAscentStage.dockingPort;
		
		interface : StagingInterface connect spacecraftLMAdapter.csmInterfacePort to commandServiceModule.serviceModule.slaInterfacePort;
		interface lesConnection : LESInterface connect commandServiceModule.commandModule.lesInterfacePort to launchEscapeSystem.cmInterfacePort;
	}

	part def SaturnV :> MultistageRocket, LaunchSystem {
		doc /* The three-stage, super heavy-lift launch vehicle used to send the Apollo spacecraft to the Moon. */
		attribute height :> ISQ::length = 110.6 [m];
		attribute launchMass :> ISQ::mass = 2970000 [kg];
		attribute payloadToLunarTransferOrbit :> ISQ::mass = 43500 [kg];
	   
		part stage1 : 'S-IC';
		part stage2 : 'S-II';
		part stage3 : 'S-IVB';
		part instrumentUnit : SaturnVInstrumentUnit;
		part :>> stages[3] = (stage1, stage2, stage3);
		part interstage1To2 : Interstage; // S-IC/S-II interstage. It carries the four S-II ullage rockets. Source: SBS (about line 2486), A12 lines 7514-7516.
		part interstage2To3 : Interstage; // S-II/S-IVB interstage (S-II aft interstage in A10 line 2986). It stays with the S-II at separation. A12 line 7522 places the S-II retro rockets in it.

		attribute :>> mass = stage1.mass + stage2.mass + stage3.mass + instrumentUnit.mass;

		interface stage1ToStage2 : StagingInterface connect stage1.upperStagePort to stage2.lowerStagePort;
		interface stage2ToStage3 : StagingInterface connect stage2.upperStagePort to  stage3.lowerStagePort;
		interface iuToStage3 : GuidanceInterface connect instrumentUnit.stageControlPort to stage3.controlPort;
	}

	part def 'F-1' :> RocketEngine {
		doc /* A single-chamber liquid-propellant rocket engine. It is the most powerful single-chamber liquid-fuel engine ever built. It powered the S-IC first stage. */
		attribute :>> thrustSeaLevel = 6770 ['kN'];
		attribute :>> thrustVacuum = 7770 ['kN'];
		attribute :>> specificImpulseVacuum = 304 ['s'];
		attribute :>> specificImpulseSeaLevel = 265.4 ['s']; // Source: NASA NTRS 20140011656, p. 8 (uprated F-1), taken from the research report. Not yet checked against the document. Stages to Saturn (STS), F-1 data table, gives 263 s minimum for the later engines.
		attribute :>> mixtureRatio = 2.27 [MeasurementReferences::one]; // Source: Stages to Saturn (STS), F-1 data table (about line 5175): 2.27, LOX and RP-1.
		attribute :>> mass = 18500 [USCustomaryUnits::lb]; // Dry weight. Source: STS, F-1 data table (about line 5170): 18,500 lb for the later engines (18,416 lb for the first engines). It is inside the dry mass of the S-IC.
	}

	part def 'J-2' :> RocketEngine {
		doc /* A liquid-fuel cryogenic rocket engine used in the S-II and S-IVB stages. The S-IVB engine could restart in orbit. The S-II engines had no restart role. */
		attribute :>> thrustVacuum = 1033 ['kN'];
		attribute :>> specificImpulseVacuum = 421 ['s'];
		attribute :>> mixtureRatio = 5.5 [MeasurementReferences::one]; // Rated point. Source: STS, J-2 data table (about line 7051): 5.5. The ratio changed in flight (4.5 to 5.5, Saturn V Step-by-Step).
		attribute :>> mass = 3492 [USCustomaryUnits::lb]; // Dry weight of the S-IVB engine. Source: STS, J-2 data table (about line 7045): 3,492 lb (3,480 lb for the S-II engine). It is inside the dry mass of the stage.
	}

	part def 'S-IVB' :> RocketStage {
		doc /* The third stage of the Saturn V, responsible for the final push into Earth orbit and the critical Translunar Injection burn. */
		// Source: NASA SP-4029, ground ignition weights of SA-506 (secondary, from MPR-SAT-FE-69-9). The dry mass is the stage structure (24,852 lbm) plus pressurants and APS fluids (1,656 lbm). It excludes the interstage and the instrument unit. The propellant mass is the loaded LOX and LH2 (236,105 lbm) and includes residuals.
		attribute :>> propellantMass = 107095 [kg];
		attribute :>> dryMass = 12024 [kg];
		attribute :>> burnTime = 144 ['s']; // First burn, 2.4 min. Source: Saturn V Step-by-Step (SBS) S-IVB data box (about line 2884), A12 stage table.
		attribute secondBurnTime :> ISQ::time = 336 ['s']; // Restart burn for translunar injection, 5.6 min. Source: SBS S-IVB data box (about line 2884).
		attribute :>> diameter = 21.7 [USCustomaryUnits::ft]; // Source: A12 stage table (about line 621), SBS S-IVB data box.
		attribute :>> length = 59.3 [USCustomaryUnits::ft]; // Same source.
		// massAtIgnition and massAtCutoff: no value. The weight table in A10 (lines 1618-1626) lost the alignment of its numbers in the text copy, so the S-IVB values are not safe.
		
		port lowerStagePort : ~StagingPort;
		port controlPort : ~ControlPort;        
		
		part auxiliaryPropulsionModule1 : AuxiliaryPropulsionModule;
		part auxiliaryPropulsionModule2 : AuxiliaryPropulsionModule;
		part ullageRockets : UllageRocketSet {
			attribute :>> motorCount = 2; // Source: A12 stage table (about line 600), SBS (about line 2867).
			attribute :>> thrustEach = 3390 [USCustomaryUnits::lbf]; // Source: A12 line 10200 and SBS (about line 2867).
			attribute :>> burnTime = 3.87 ['s']; // Source: A12 line 10199. SBS gives just under 4 s.
		}
		part batteries : StageBattery[4]; // Fwd 1 (83 lb), fwd 2 (20 lb), aft 1 (83 lb), aft 2 (150 lb, two 28 V batteries in series). Source: A10 lines 3588-3604. The weight is inside the dry mass.
		
		part engine : 'J-2';
		part :>> engines[1] = (engine);
	}

	part def 'S-II' :> RocketStage {
		doc /* The second stage of the Saturn V, providing massive thrust in the upper atmosphere and vacuum of space. */
		attribute :>> propellantMass = 443000 [SI::kg];
		attribute :>> dryMass = 36200 [kg];
		attribute :>> burnTime = 366 ['s']; // 6.1 min. Source: A12 stage table (about line 621), SBS S-II data box (about line 2534).
		attribute :>> diameter = 33 [USCustomaryUnits::ft]; // Source: A12 stage table, A10 line 2270, SBS S-II data box.
		attribute :>> length = 81.5 [USCustomaryUnits::ft]; // Source: A12 stage table, SBS S-II data box (A10 line 2270 gives about 81 ft).
		attribute :>> massAtIgnition = 1459300 [USCustomaryUnits::lb]; // Total vehicle weight at S-II ignition. Source: A10 lines 1618-1626 (AS-505, Apollo 10, approximate). The S-II cutoff value is not safe in the text copy and is left out.
		
		port lowerStagePort : ~StagingPort;
		port upperStagePort : StagingPort;
		
		part ullageRockets : UllageRocketSet {
			attribute :>> motorCount = 4; // Source: A12 stage table (about line 600), SBS (about line 2486).
			attribute :>> thrustEach = 23000 [USCustomaryUnits::lbf]; // Source: A12 line 7497, SBS (about line 2486).
			attribute :>> burnTime = 3.75 ['s']; // Source: A12 line 7497.
		}
		part retroRockets : RetroRocketSet {
			attribute :>> motorCount = 4; // Source: A12 stage table (about line 600).
			attribute :>> thrustEach = 34810 [USCustomaryUnits::lbf]; // Source: A12 line 7617.
			attribute :>> burnTime = 1.52 ['s']; // Source: A12 line 7619.
		}
		part batteries : StageBattery[4]; // Four 28 V batteries of 165 lb each, 35 Ah. Two of them are in series for a 56 V source. Source: A10 lines 2913-2929. The weight is inside the dry mass.
		
		part engine1 : 'J-2';
		part engine2 : 'J-2';
		part engine3 : 'J-2';
		part engine4 : 'J-2';
		part engine5 : 'J-2';
		part :>> engines[5] = (engine1, engine2, engine3, engine4, engine5);
	}

	part def 'S-IC' :> RocketStage {
		doc /* The first stage of the Saturn V, providing about 7.6 million pounds of thrust for liftoff. */
		attribute :>> propellantMass = 2077000 [kg];
		attribute :>> dryMass = 137000 [kg];
		// The thrust sums (sea level 33.85 MN, vacuum 38.85 MN) come from RocketStage and the five F-1 engines.
		attribute :>> burnTime = 168 ['s']; // 2.8 min. Source: A12 stage table (about line 621). SBS S-IC data box (about line 1943) gives 2.7 min.
		attribute :>> diameter = 33 [USCustomaryUnits::ft]; // Source: A12 stage table, A10 line 1685, SBS S-IC data box. The base with the fins is 63 ft.
		attribute :>> length = 138 [USCustomaryUnits::ft]; // Source: A12 stage table, A10 line 1685, SBS S-IC data box.
		attribute :>> massAtIgnition = 6492800 [USCustomaryUnits::lb]; // Total vehicle weight at S-IC ignition. Source: A10 lines 1618-1626 (AS-505, Apollo 10, approximate).
		attribute :>> massAtCutoff = 1839700 [USCustomaryUnits::lb]; // Total vehicle weight at S-IC outboard engine cutoff. Same source.

		port upperStagePort : StagingPort;
		
		part retroRockets : RetroRocketSet {
			attribute :>> motorCount = 8; // Source: A12 stage table (about line 600).
			attribute :>> thrustEach = 75800 [USCustomaryUnits::lbf]; // Source: A12 stage table (about line 600). SBS (about line 2509) gives 88,600 lb.
			attribute :>> burnTime = 0.541 ['s']; // Source: A12 stage table (about line 593). The text copy is poor; the value is not checked against the page image.
		}
		part batteries : StageBattery[2]; // Battery 1 (operational, 22 lb) and battery 2 (measurement, 55 lb), 28 V. Source: A10 lines 2249-2265, A12 line 5270. The weight is inside the dry mass.
		
		part engine1 : 'F-1';
		part engine2 : 'F-1';
		part engine3 : 'F-1';
		part engine4 : 'F-1';
		part engine5 : 'F-1';
		part :>> engines[5] = (engine1, engine2, engine3, engine4, engine5);
	}

	part def ExtravehicularMobilityUnit :> System, EVASystem {
		doc /* The 'A7L' spacesuit, a self-contained personal spacecraft providing life support for lunar EVAs. */
		attribute massOnEarth :> ISQ::mass = 83 [kg];
		attribute nominalOperatingPressure :> ISQ::pressure = 25.5 ['kPa'];
		attribute lifeSupportDuration :> ISQ::time = 7 ['h'];
		
		part psa: PressureGarmentAssembly;
		part plss: PortableLifeSupportSystem;
		
		interface suitToPLSSUmbilical : EVAInterface connect plss.umbilicalPort to psa.umbilicalPort;
	}

	part def PressureGarmentAssembly :> HardwareComponent {
		doc /* The main suit portion, providing pressure and mobility. */
		port umbilicalPort : ~EVAUmbilicalPort;
	}

	part def PortableLifeSupportSystem :> HardwareComponent {
		doc /* The 'backpack' containing oxygen, CO2 scrubbers, cooling water, and communications equipment. */
		port umbilicalPort : EVAUmbilicalPort;
	}	
}