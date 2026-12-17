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
	private import TechnicalSoftwarePackage::*;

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
		attribute mixtureRatio : RatioValue {
			doc /* Mass flow of the oxidizer divided by the mass flow of the fuel. */
		}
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
		attribute diameter :> ISQ::length = 260 [USCustomaryUnits::'in'] {
			doc /* Source: A10 line 3613 (260 in, about 21.7 ft). */
		}
		attribute length :> ISQ::length = 36 [USCustomaryUnits::'in'] {
			doc /* Height of the cylinder. Source: A10 line 3613 (36 in, 3.0 ft in the A12 stage table). */
		}
		
		port lowerPort : ~StagingPort {
			doc /* Structural attachment to the forward end of the S-IVB stage. Source: A10 line 3612. */
		}
		port stage1ControlPort : ControlPort;
		port stage2ControlPort : ControlPort;
		port stage3ControlPort : ControlPort;
		port payloadInterfacePort : PayloadInterfacePort;

		part lvdc : LVDC {
			doc /* Source: SBS lines 164-166. The computer runs the flight program (the part flightProgram of LVDC). */
		}
		part unifiedSBand : UnifiedSBandSystem {
			doc /* Source: A10 lines 1546-1547 and A12 lines 12484-12491. */
		}
		part emergencyDetectionSystem : EmergencyDetectionSystem;
		part batteries : StageBattery[3] {
			doc /* Three batteries of about 165 lb each, 28 V, 350 Ah. Source: A10 lines 3866-3876. SBS (about line 1069) gives four batteries for the unit. The weight is inside the dry mass. */
		}

		binding lvdcToStage1Control bind lvdc.stage1ControlPort = stage1ControlPort {
			doc /* The path from the computer to the S-IC: the computer, then the port of the unit, then the stage. The interface iuToStage1 of the launch vehicle connects the port of the unit to the stage. Source: SBS lines 164-166. */
		}
		binding lvdcToStage2Control bind lvdc.stage2ControlPort = stage2ControlPort {
			doc /* The path from the computer to the S-II. See lvdcToStage1Control. */
		}
		binding lvdcToStage3Control bind lvdc.stage3ControlPort = stage3ControlPort {
			doc /* The path from the computer to the S-IVB. See lvdcToStage1Control. */
		}
	}

	part def ApolloLaunchEscapeSystem :> HardwareComponent, PowerConsumer  {
		doc /* A solid-fueled rocket tower mounted atop the Command Module to pull it away from the launch vehicle in an emergency. The system stays a HardwareComponent with one mass value of 4170 kg. No source gives dry mass and propellant mass of the motors, so the system is not a FuelledComponent. */
		attribute :>> mass = 4170 [kg];
		attribute :>> powerLoad = 50 [W];
		attribute :>> failureRate = 1E-7 [1/h];
		
		port cmInterfacePort : ~LaunchEscapeSystemPort;

		part launchEscapeMotor : LaunchEscapeMotor;
		part pitchControlMotor : LaunchEscapeMotor;
		part towerJettisonMotor : LaunchEscapeMotor;
	}


	part def ReactionControlQuad :> HardwareComponent {
		doc /* A cluster of small attitude control engines. The Service Module has four clusters of four chambers each. The Lunar Module has four quads of four engines each. The quad has no mass value and no thrust value in the definition: no source in the repo gives the Service Module thrust, and the mass is inside the module mass. */
		attribute engineCount : ScalarValues::Integer = 4 {
			doc /* Source: A10 lines 3997-3998 (SM: 4 clusters, 4 chambers each), CH lines 7696 and 7800-7802 (LM: quads of four engines). */
		}
		attribute engineThrust :> ISQ::force {
			doc /* No value in the definition. The Lunar Module usages set it. */
		}
	}

	part def FuelCell :> PowerProvider {
		doc /* A hydrogen and oxygen fuel cell of the Service Module. It makes the main electrical power of the CSM. The fuel cell has no mass value, because its mass is inside the module mass. The fuel cell has no power value: no source in the repo gives it. The default powerGenerated of 0 W means 'no value', not 'no power'. */
	}

	part def SpacecraftBattery :> PowerProvider {
		doc /* A battery of the Command and Service Module. It gives power at critical times, when the fuel cells cannot. The battery has no mass value and no power value: no source in the repo gives them. The default powerGenerated of 0 W means 'no value', not 'no power'. */
	}

	part def HeatShield :> HardwareComponent {
		doc /* One segment of the ablative heat shield of the Command Module. It protects the crew and the structure from the heat of atmospheric reentry. The segment has no mass value, because its mass is inside the Command Module mass. */
	}

	part def ParachuteSet :> HardwareComponent {
		doc /* The parachute system of the Command Module. It slows the module for a water landing. The set has no mass value, because its mass is inside the Command Module mass. */
		attribute mainParachuteCount : ScalarValues::Integer;
	}

	part def DockingProbe :> HardwareComponent {
		doc /* The probe of the Command Module docking mechanism. It fits into the drogue of the Lunar Module. */
		attribute captureLatchCount : ScalarValues::Integer = 3 {
			doc /* Source: SBS lines 3371-3373 (three latches in the docking probe). */
		}
		attribute dockingRingLatchCount : ScalarValues::Integer = 12 {
			doc /* Source: SBS lines 3374-3375 and CH lines 7044 and 14062 (twelve latches on the docking ring). */
		}
	}

	part def DockingDrogue :> HardwareComponent {
		doc /* The dish-shaped drogue of the Lunar Module docking mechanism, at the top of the ascent stage. It receives the probe of the Command Module. Source: CH lines 7036-7044. */
	}

	part def LandingGearAssembly :> HardwareComponent {
		doc /* One retractable landing gear leg of the Lunar Module descent stage. It absorbs the energy of the lunar touchdown. The leg has no mass value, because its mass is inside the descent stage dry mass. */
	}

	part def Radiator :> HardwareComponent {
		doc /* A set of radiators on the outside of the Service Module. They reject waste heat to space. The set has no mass value, because its mass is inside the Service Module mass. */
	}

	part def ApolloCommandModule :> HardwareComponent, PowerConsumer {
		doc /* The conical crew cabin, control center, and reentry vehicle. */
		attribute :>> mass = 5840 [kg];
		attribute :>> powerLoad = 2000 [W];
		attribute :>> failureRate = 1.5E-6 [1/h];

		port umbilicalPort : ~UmbilicalPort;
		port dockingPort : DockingPort;
		port lesInterfacePort : LaunchEscapeSystemPort;

		part forwardHeatShield : HeatShield {
			doc /* The heat shield has three segments. Source: A10 lines 3987-3989. */
		}
		part crewCompartmentHeatShield : HeatShield;
		part aftHeatShield : HeatShield;
		part parachutes : ParachuteSet {
			attribute :>> mainParachuteCount = 3 {
				doc /* Source: CH lines 4962 and 17102-17104 (a cluster of three main parachutes). The drogue and pilot parachute counts are left out: the figure text at CH line 5033 is not safe. */
			}
		}
		part dockingProbe : DockingProbe;
		part guidanceComputer : ApolloGuidanceComputer {
			doc /* The Command Module Computer (CMC). It runs Comanche 055 (Colossus 2A). Source: SBS lines 4075-4087 and 4218-4222. */
			part :>> flightSoftware : Comanche055;
		}
		part dsky : DSKY[2] {
			doc /* One on the main control panel and one in the lower equipment bay. Source: SBS lines 4260-4263. */
		}
		part imu : InertialMeasurementUnit {
			doc /* The inertial measurement unit of the Command Module. Source: SBS lines 4371-4397. */
		}

		interface cmcToDsky : DSKYInterface connect guidanceComputer.dskyPort to dsky.computerPort {
			doc /* The connection of the Command Module Computer to the two DSKY units. Source: SBS lines 4099-4100 and 4260-4263. */
		}
		interface cmcToImu : IMUInterface connect guidanceComputer.imuPort to imu.computerPort {
			doc /* The connection of the Command Module Computer to the inertial measurement unit. Source: SBS lines 4371-4397. */
		}
		part sextant : OpticalSextant {
			doc /* Source: SBS lines 3048-3050. */
		}
		part unifiedSBand : UnifiedSBandSystem {
			doc /* Source: A10 lines 1546-1547 (used in the spacecraft). */
		}
		part vhfTransceiver : VHFTransceiver {
			doc /* Source: CH line 17243 (VHF voice contact at recovery). No source in the repo gives the unit. */
		}
		part entryBatteries : SpacecraftBattery[3] {
			doc /* Entry and postlanding batteries. Source: SBS lines 531-536. */
		}
		part pyroBatteries : SpacecraftBattery[2] {
			doc /* Pyrotechnic batteries. Source: SBS lines 542-546. */
		}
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

		part sps : RocketEngine {
			doc /* The gimballed Service Propulsion System engine. It can restart up to 30 times (A10 lines 3997-3998). The engine mass is inside the dry mass. The module values maxThrust and specificImpulse stay as they are. */
			attribute :>> thrustVacuum = 91.2 ['kN'] {
				doc /* Source: CH lines 7830-7831 (91 200 newtons, 20 500 pounds). */
			}
		}
		part fuelCells : FuelCell[3] {
			doc /* Source: SBS lines 531 and 536 (three fuel cells in the Service Module), CH line 13123. */
		}
		part reactionControlQuads : ReactionControlQuad[4] {
			doc /* Four clusters of four chambers each. Source: A10 lines 3997-3998. */
		}
		part environmentalControlRadiators : Radiator {
			doc /* Two sets of radiators on the outside of the Service Module: one for the environmental control system and one for the electrical power system. Source: SBS lines 3039-3043. */
		}
		part electricalPowerRadiators : Radiator;
		part jettisonControlBatteries : SpacecraftBattery[2] {
			doc /* Source: SBS lines 539-540. */
		}
	}

	part def ApolloCommandServiceModule :> HardwareComponent, PowerConsumer, PowerProvider, CommandServiceModuleSystem {
		doc /* The combined Command and Service Module (CSM), which functions as the primary spacecraft for lunar transit and Earth return. The failure rate is the sum of the failure rates of the two modules (series model). */
		part commandModule : ApolloCommandModule;
		part serviceModule : ApolloServiceModule;
		
		attribute :>> mass = commandModule.mass + serviceModule.mass;
		attribute :>> failureRate = commandModule.failureRate + serviceModule.failureRate;
		attribute :>> powerGenerated = serviceModule.powerGenerated;
		attribute :>> powerLoad = commandModule.powerLoad + serviceModule.powerLoad;
		
		interface cmSMUmbilical : CSMInterface connect serviceModule.umbilicalPort to commandModule.umbilicalPort {
			attribute :>> voltageDrop = 0.5 ['%'] {
				doc /* Postulated placeholder. No source gives the value. */
			}
		}
	}

	part def ApolloLunarModule :> HardwareComponent, PowerConsumer, PowerProvider, LunarModuleSystem {
		doc /* The two-stage vehicle that performed the lunar landing and ascent. The failure rate is the sum of the two stage failure rates (series model). */
		
		part lunarModuleDescentStage : LunarModuleDescentStage;
		part lunarModuleAscentStage : LunarModuleAscentStage;
		part guidanceComputer : ApolloGuidanceComputer {
			doc /* The LM Guidance Computer (LGC). It runs Luminary 099 (Luminary 1A). Source: SBS lines 4075-4087 and 4538-4541. The source does not name the stage that carries it. */
			part :>> flightSoftware : Luminary099;
		}
		part dsky : DSKY {
			doc /* One unit in the Lunar Module. Source: SBS lines 4263-4264. */
		}
		part imu : InertialMeasurementUnit {
			doc /* The inertial measurement unit of the Lunar Module. It is identical to the unit of the Command Module. Source: SBS lines 4371-4397. */
		}

		interface lgcToDsky : DSKYInterface connect guidanceComputer.dskyPort to dsky.computerPort {
			doc /* The connection of the LM Guidance Computer to the DSKY. Source: SBS lines 4099-4100 and 4263-4264. */
		}
		interface lgcToImu : IMUInterface connect guidanceComputer.imuPort to imu.computerPort {
			doc /* The connection of the LM Guidance Computer to the inertial measurement unit. Source: SBS lines 4371-4397. */
		}

		attribute :>> mass = lunarModuleDescentStage.mass + lunarModuleAscentStage.mass;
		attribute :>> failureRate = lunarModuleDescentStage.failureRate + lunarModuleAscentStage.failureRate;
		attribute :>> powerGenerated = lunarModuleDescentStage.powerGenerated + lunarModuleAscentStage.powerGenerated;
		attribute :>> powerLoad = lunarModuleDescentStage.powerLoad + lunarModuleAscentStage.powerLoad;
		
		interface lmInterstage : LMStagingInterface connect lunarModuleDescentStage.upperStagePort to lunarModuleAscentStage.lowerStagePort;
	}

	part def LunarModuleDescentStage :> PropelledSpacecraft, PowerConsumer, PowerProvider {
		doc /* The lower portion of the Lunar Module, used for the powered landing and as a launch platform for the ascent stage. The lunar surface equipment is stowed in the descent stage. Source for the EASEP stowage: CH lines 18895-18897 (scientific equipment bay, left rear quadrant). No source in the repository names the bay of the other items. The items have no mass value. */
		attribute :>> dryMass = 2100 [kg];
		attribute :>> propellantMass = 8250 [kg];
		attribute :>> maxThrust = 45 ['kN'];
		attribute :>> specificImpulse = 305 ['s'];
		attribute :>> powerGenerated = 1500 [W];
		attribute :>> powerLoad = 1000 [W];
		attribute :>> failureRate = 3.0E-6 [1/h];

		port upperStagePort : LMStagingPort;

		part dps : RocketEngine {
			doc /* The throttleable descent engine. The engine mass is inside the dry mass. The module values maxThrust and specificImpulse stay as they are. */
			attribute :>> thrustVacuum = 43.9 ['kN'] {
				doc /* Maximum thrust. Source: CH lines 7828-7829 (43 900 newtons, 9870 pounds). */
			}
			attribute thrustMinimum :> ISQ::force = 4.39 ['kN'] {
				doc /* Minimum thrust for delicate maneuvers. The value is 10 percent of the maximum thrust, as requirement CLR-R057 asks. The source (CH lines 7829-7830) gives 4700 newtons (1050 pounds), which is 10.7 percent. The model value is rounded down to the limit of the requirement. */
			}
		}
		part landingGear : LandingGearAssembly[4] {
			doc /* Four retractable landing gear assemblies. Source: A10 lines 4008-4009. */
		}
		part landingRadar : LandingRadar {
			doc /* The antenna is on the descent stage. Source: CH line 7398. */
		}
		part easep : EASEP;
		part flagAssembly : FlagAssembly;
		part sampleTongs : SampleTongs;
		part tvCamera : TVCamera;
	}

	part def LunarModuleAscentStage :> PropelledSpacecraft, PowerConsumer, PowerProvider {
		doc /* The upper portion of the Lunar Module, which served as the crew cabin and ascent vehicle to leave the lunar surface. The ascent stage has VHF, S-band and rendezvous radar capabilities. Source: A10 lines 4005-4007. */
		attribute :>> dryMass = 2220 [kg];
		attribute :>> propellantMass = 2370 [kg];
		attribute :>> maxThrust = 16 ['kN'];
		attribute :>> specificImpulse = 311 ['s'];
		attribute :>> powerGenerated = 1500 [W];
		attribute :>> powerLoad = 1200 [W];
		attribute :>> failureRate = 2.5E-6 [1/h];		
		
		port lowerStagePort : ~LMStagingPort;
		port dockingPort : DockingPort;

		part aps : RocketEngine {
			doc /* The fixed-thrust ascent engine. The engine mass is inside the dry mass. The module values maxThrust and specificImpulse stay as they are. */
			attribute :>> thrustVacuum = 15.5 ['kN'] {
				doc /* Source: CH lines 7826-7827 (about 15 500 newtons, 3500 pounds). */
			}
		}
		part reactionControlQuads : ReactionControlQuad[4] {
			doc /* Sixteen small attitude control engines in four quads around the ascent stage. Source: CH lines 7800-7802. */
			attribute :>> engineThrust = 100 [USCustomaryUnits::lbf] {
				doc /* Source: CH lines 7921-7922 (100-pound-thrust attitude control thrusters). */
			}
		}
		part dockingDrogue : DockingDrogue;
		part rendezvousRadar : RendezvousRadar;
		part unifiedSBand : UnifiedSBandSystem;
		part vhfTransceiver : VHFTransceiver;
		part highGainAntenna : HighGainAntenna {
			doc /* The S-band steerable antenna. Source: CH line 7753. */
		}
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
		part commandServiceModule : ApolloCommandServiceModule :>> commandServiceModuleSystem;
		part lunarModule : ApolloLunarModule :>> lunarModuleSystem;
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
		part interstage1To2 : Interstage {
			doc /* S-IC/S-II interstage. It carries the four S-II ullage rockets. Source: SBS (about line 2486), A12 lines 7514-7516. */
		}
		part interstage2To3 : Interstage {
			doc /* S-II/S-IVB interstage (S-II aft interstage in A10 line 2986). It stays with the S-II at separation. A12 line 7522 places the S-II retro rockets in it. */
		}

		attribute :>> mass = stage1.mass + stage2.mass + stage3.mass + instrumentUnit.mass;

		interface stage1ToStage2 : StagingInterface connect stage1.upperStagePort to stage2.lowerStagePort;
		interface stage2ToStage3 : StagingInterface connect stage2.upperStagePort to  stage3.lowerStagePort;
		interface stage3ToIU : StagingInterface connect stage3.upperStagePort to instrumentUnit.lowerPort;
		interface iuToStage1 : GuidanceInterface connect instrumentUnit.stage1ControlPort to stage1.controlPort;
		interface iuToStage2 : GuidanceInterface connect instrumentUnit.stage2ControlPort to stage2.controlPort;
		interface iuToStage3 : GuidanceInterface connect instrumentUnit.stage3ControlPort to stage3.controlPort {
			attribute :>> telemetryLatency = 0.005 [s] {
				doc /* Postulated placeholder. No source gives the value. */
			}
		}
	}

	part def 'F-1' :> RocketEngine {
		doc /* A single-chamber liquid-propellant rocket engine. It is the most powerful single-chamber liquid-fuel engine ever built. It powered the S-IC first stage. */
		attribute :>> thrustSeaLevel = 6770 ['kN'];
		attribute :>> thrustVacuum = 7770 ['kN'];
		attribute :>> specificImpulseVacuum = 304 ['s'];
		attribute :>> specificImpulseSeaLevel = 265.4 ['s'] {
			doc /* Source: NASA NTRS 20140011656, p. 8 (uprated F-1), taken from the research report. Not yet checked against the document. Stages to Saturn (STS), F-1 data table, gives 263 s minimum for the later engines. */
		}
		attribute :>> mixtureRatio = 2.27 [MeasurementReferences::one] {
			doc /* Source: Stages to Saturn (STS), F-1 data table (about line 5175): 2.27, LOX and RP-1. */
		}
		attribute :>> mass = 18500 [USCustomaryUnits::lb] {
			doc /* Dry weight. Source: STS, F-1 data table (about line 5170): 18,500 lb for the later engines (18,416 lb for the first engines). It is inside the dry mass of the S-IC. */
		}
	}

	part def 'J-2' :> RocketEngine {
		doc /* A liquid-fuel cryogenic rocket engine used in the S-II and S-IVB stages. The S-IVB engine could restart in orbit. The S-II engines had no restart role. */
		attribute :>> thrustVacuum = 1033 ['kN'];
		attribute :>> specificImpulseVacuum = 421 ['s'];
		attribute :>> mixtureRatio = 5.5 [MeasurementReferences::one] {
			doc /* Rated point. Source: STS, J-2 data table (about line 7051): 5.5. The ratio changed in flight (4.5 to 5.5, Saturn V Step-by-Step). */
		}
		attribute :>> mass = 3492 [USCustomaryUnits::lb] {
			doc /* Dry weight of the S-IVB engine. Source: STS, J-2 data table (about line 7045): 3,492 lb (3,480 lb for the S-II engine). It is inside the dry mass of the stage. */
		}
	}

	part def 'S-IVB' :> RocketStage {
		doc /* The third stage of the Saturn V, responsible for the final push into Earth orbit and the critical Translunar Injection burn. Source: NASA SP-4029, ground ignition weights of SA-506 (secondary, from MPR-SAT-FE-69-9). The dry mass is the stage structure (24,852 lbm) plus pressurants and APS fluids (1,656 lbm). It excludes the interstage and the instrument unit. The propellant mass is the loaded LOX and LH2 (236,105 lbm) and includes residuals. The attributes massAtIgnition and massAtCutoff have no value. The weight table in A10 (lines 1618-1626) lost the alignment of its numbers in the text copy, so the S-IVB values are not safe. */
		attribute :>> propellantMass = 107095 [kg];
		attribute :>> dryMass = 12024 [kg];
		attribute :>> burnTime = 144 ['s'] {
			doc /* First burn, 2.4 min. Source: Saturn V Step-by-Step (SBS) S-IVB data box (about line 2884), A12 stage table. */
		}
		attribute secondBurnTime :> ISQ::time = 336 ['s'] {
			doc /* Restart burn for translunar injection, 5.6 min. Source: SBS S-IVB data box (about line 2884). */
		}
		attribute :>> diameter = 21.7 [USCustomaryUnits::ft] {
			doc /* Source: A12 stage table (about line 621), SBS S-IVB data box. */
		}
		attribute :>> length = 59.3 [USCustomaryUnits::ft] {
			doc /* Same source. */
		}
		
		port lowerStagePort : ~StagingPort;
		port upperStagePort : StagingPort {
			doc /* Structural attachment of the instrument unit. Source: A10 line 3612. */
		}
		port controlPort : ~ControlPort;
		
		part auxiliaryPropulsionModule1 : AuxiliaryPropulsionModule;
		part auxiliaryPropulsionModule2 : AuxiliaryPropulsionModule;
		part ullageRockets : UllageRocketSet {
			attribute :>> motorCount = 2 {
				doc /* Source: A12 stage table (about line 600), SBS (about line 2867). */
			}
			attribute :>> thrustEach = 3390 [USCustomaryUnits::lbf] {
				doc /* Source: A12 line 10200 and SBS (about line 2867). */
			}
			attribute :>> burnTime = 3.87 ['s'] {
				doc /* Source: A12 line 10199. SBS gives just under 4 s. */
			}
		}
		part batteries : StageBattery[4] {
			doc /* Fwd 1 (83 lb), fwd 2 (20 lb), aft 1 (83 lb), aft 2 (150 lb, two 28 V batteries in series). Source: A10 lines 3588-3604. The weight is inside the dry mass. */
		}
		
		part engine : 'J-2';
		part :>> engines[1] = (engine);
	}

	part def 'S-II' :> RocketStage {
		doc /* The second stage of the Saturn V, providing massive thrust in the upper atmosphere and vacuum of space. */
		attribute :>> propellantMass = 443000 [SI::kg];
		attribute :>> dryMass = 36200 [kg];
		attribute :>> burnTime = 366 ['s'] {
			doc /* 6.1 min. Source: A12 stage table (about line 621), SBS S-II data box (about line 2534). */
		}
		attribute :>> diameter = 33 [USCustomaryUnits::ft] {
			doc /* Source: A12 stage table, A10 line 2270, SBS S-II data box. */
		}
		attribute :>> length = 81.5 [USCustomaryUnits::ft] {
			doc /* Source: A12 stage table, SBS S-II data box (A10 line 2270 gives about 81 ft). */
		}
		attribute :>> massAtIgnition = 1459300 [USCustomaryUnits::lb] {
			doc /* Total vehicle weight at S-II ignition. Source: A10 lines 1618-1626 (AS-505, Apollo 10, approximate). The S-II cutoff value is not safe in the text copy and is left out. */
		}
		
		port lowerStagePort : ~StagingPort;
		port upperStagePort : StagingPort;
		port controlPort : ~ControlPort;

		part ullageRockets : UllageRocketSet {
			attribute :>> motorCount = 4 {
				doc /* Source: A12 stage table (about line 600), SBS (about line 2486). */
			}
			attribute :>> thrustEach = 23000 [USCustomaryUnits::lbf] {
				doc /* Source: A12 line 7497, SBS (about line 2486). */
			}
			attribute :>> burnTime = 3.75 ['s'] {
				doc /* Source: A12 line 7497. */
			}
		}
		part retroRockets : RetroRocketSet {
			attribute :>> motorCount = 4 {
				doc /* Source: A12 stage table (about line 600). */
			}
			attribute :>> thrustEach = 34810 [USCustomaryUnits::lbf] {
				doc /* Source: A12 line 7617. */
			}
			attribute :>> burnTime = 1.52 ['s'] {
				doc /* Source: A12 line 7619. */
			}
		}
		part batteries : StageBattery[4] {
			doc /* Four 28 V batteries of 165 lb each, 35 Ah. Two of them are in series for a 56 V source. Source: A10 lines 2913-2929. The weight is inside the dry mass. */
		}
		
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
		attribute :>> burnTime = 168 ['s'] {
			doc /* 2.8 min. Source: A12 stage table (about line 621). SBS S-IC data box (about line 1943) gives 2.7 min. */
		}
		attribute :>> diameter = 33 [USCustomaryUnits::ft] {
			doc /* Source: A12 stage table, A10 line 1685, SBS S-IC data box. The base with the fins is 63 ft. */
		}
		attribute :>> length = 138 [USCustomaryUnits::ft] {
			doc /* Source: A12 stage table, A10 line 1685, SBS S-IC data box. */
		}
		attribute :>> massAtIgnition = 6492800 [USCustomaryUnits::lb] {
			doc /* Total vehicle weight at S-IC ignition. Source: A10 lines 1618-1626 (AS-505, Apollo 10, approximate). */
		}
		attribute :>> massAtCutoff = 1839700 [USCustomaryUnits::lb] {
			doc /* Total vehicle weight at S-IC outboard engine cutoff. Same source. */
		}

		port upperStagePort : StagingPort;
		port controlPort : ~ControlPort {
			doc /* The IU commands the cutoff and the separation of this stage. The ignition is a ground sequence (A12 line 14433). */
		}

		part retroRockets : RetroRocketSet {
			attribute :>> motorCount = 8 {
				doc /* Source: A12 stage table (about line 600). */
			}
			attribute :>> thrustEach = 75800 [USCustomaryUnits::lbf] {
				doc /* Source: A12 stage table (about line 600). SBS (about line 2509) gives 88,600 lb. */
			}
			attribute :>> burnTime = 0.541 ['s'] {
				doc /* Source: A12 stage table (about line 593). The text copy is poor; the value is not checked against the page image. */
			}
		}
		part batteries : StageBattery[2] {
			doc /* Battery 1 (operational, 22 lb) and battery 2 (measurement, 55 lb), 28 V. Source: A10 lines 2249-2265, A12 line 5270. The weight is inside the dry mass. */
		}
		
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
		
		part psa: PressureGarmentAssembly {
			doc /* The pressure-garment assembly has the helmet and the integrated thermal garment (CH lines 14486-14487). */
		}
		part plss: PortableLifeSupportSystem {
			doc /* The PLSS radio (communicators and remote control unit) is not modeled. */
		}
		part liquidCoolingGarment : LiquidCoolingGarment;
		part visorAssembly : VisorAssembly;
		part gloves : EMUGloves;
		part boots : EMUBoots;
		part oxygenPurgeSystem : OxygenPurgeSystem;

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


	part def LiquidCoolingGarment :> HardwareComponent {
		doc /* The liquid-cooled undergarment of the EMU. It is a part of the EMU list in CH lines 14486-14489. */
	}

	part def VisorAssembly :> HardwareComponent {
		doc /* The visor assembly of the EMU. It is a part of the EMU list in CH lines 14486-14489. */
	}

	part def EMUGloves :> HardwareComponent {
		doc /* The gloves of the EMU. They are a part of the EMU list in CH lines 14486-14489. */
	}

	part def EMUBoots :> HardwareComponent {
		doc /* The boots of the EMU. They are a part of the EMU list in CH lines 14486-14489. */
	}

	part def OxygenPurgeSystem :> HardwareComponent {
		doc /* The oxygen purge system of the EMU. It is a part of the EMU list in CH lines 14486-14489. */
	}


	abstract part def LunarSurfaceEquipment :> HardwareComponent {
		doc /* An item that the crew carries to the lunar surface in the Lunar Module and uses or leaves there. */
	}

	part def FlagAssembly :> LunarSurfaceEquipment {
		doc /* The United States flag with its telescoping pole. The crew set it up on the Moon. Source: CH lines 16754-16756 (the telescoping pole did not extend fully). */
	}

	part def SampleTongs :> LunarSurfaceEquipment {
		doc /* The hand tongs that the crew used to pick up rock samples from the surface. Source: CH lines 18998-18999. */
	}

	part def PassiveSeismicExperiment :> LunarSurfaceEquipment {
		doc /* The seismometer package of the EASEP. It measures meteoroid impacts and moonquakes. It has a solar panel array, a data subsystem and two radioisotope heaters for the lunar night. The complete package weighs 45 kg (CH line 18955). The model sets no mass value. Source: CH lines 18909-18950. */
		attribute longPeriodSeismometerCount : ScalarValues::Integer = 3 {
			doc /* Source: CH line 18909. */
		}
		attribute shortPeriodSeismometerCount : ScalarValues::Integer = 1 {
			doc /* One vertical seismometer. Source: CH lines 18909-18910. */
		}
		attribute radioisotopeHeaterCount : ScalarValues::Integer = 2 {
			doc /* Source: CH lines 18940-18942. */
		}
	}

	part def LaserRangingRetroreflector :> LunarSurfaceEquipment {
		doc /* The retroreflector array of the EASEP. It has cubes of fused silica and a folding support structure that the crew aims at the Earth. Laser beams from the Earth return to their origin and give the Earth-Moon distance. Source: CH lines 18920-18924. */
	}

	part def EASEP :> LunarSurfaceEquipment {
		doc /* The Early Apollo Scientific Experiments Package. It has two independent, self-contained experiments. Together they weigh 77 kg and fill 0.34 cubic meters (CH lines 18904-18907). The model sets no mass value. The crew carried the package in the scientific equipment bay at the left rear quadrant of the descent stage (CH lines 18895-18897). */
		part passiveSeismicExperiment : PassiveSeismicExperiment;
		part laserRangingRetroreflector : LaserRangingRetroreflector;
	}

	part def TVCamera :> LunarSurfaceEquipment {
		doc /* The television camera that sent live pictures from the lunar surface to the Earth. Source: CH lines 16679 and 16911-16914. */
	}


	part def ApolloGuidanceComputer :> HardwareComponent, GuidanceNavigationAndControlSystem {
		doc /* The Apollo Guidance Computer (AGC). Every lunar landing mission had two: one in the Command Module (the CMC) and one in the Lunar Module (the LGC). The two computers used essentially the same hardware and different software. Source: SBS lines 4075-4087 and 4218-4222. The model sets no mass value. The source gives about 70 pounds, and this mass is part of the module mass. The computer is the hardware. The flight software runs on it (the part flightSoftware). */
		attribute wordLength : ScalarValues::Integer = 15 {
			doc /* Bits per word. Source: SBS line 4096. */
		}
		port dskyPort : DSKYPort {
			doc /* The connection to the display and keyboard unit (DSKY). Source: SBS lines 4099-4100. */
		}
		port imuPort : IMUPort {
			doc /* The connection to the inertial measurement unit (IMU). Source: SBS lines 4371-4397. */
		}
		attribute erasableMemoryWords : ScalarValues::Integer = 2048 {
			doc /* The source gives 2K words (SBS line 4095). The value uses K = 1024. */
		}
		attribute fixedMemoryWords : ScalarValues::Integer = 36864 {
			doc /* The source gives 36K words (SBS line 4095). The value uses K = 1024. */
		}
		part flightSoftware : AGCFlightSoftware[1] {
			doc /* The flight software that runs on this computer. The usage of the computer in the Command Module redefines it as Comanche 055. The usage in the Lunar Module redefines it as Luminary 099. */
		}
	}

	part def DSKY :> HardwareComponent {
		doc /* The display and keyboard unit that gives the crew an interface to the guidance computer. The Command Module has two units: one on the main control panel and one in the lower equipment bay, next to the sextant. The Lunar Module has one unit. Source: SBS lines 4260-4264. */

		port computerPort : ~DSKYPort {
			doc /* The connection to the guidance computer. */
		}
	}

	part def InertialMeasurementUnit :> HardwareComponent {
		doc /* The inertial measurement unit (IMU) is a stable platform with gyroscopes and accelerometers. It finds changes of the attitude and of the motion of the vehicle and sends them to the guidance computer. The Command Module and the Lunar Module each have an identical unit. The instrument unit of the Saturn V has a similar unit, which the model does not include. Source: SBS lines 4371-4397. */

		port computerPort : ~IMUPort {
			doc /* The connection to the guidance computer. */
		}
	}

	part def OpticalSextant :> HardwareComponent {
		doc /* The sextant (the Alignment Optical Telescope) in the lower equipment bay of the Command Module. The crew uses it for star sightings, to align the inertial measurement unit. It is for navigation only. Source: SBS lines 3048-3054. */
	}

	part def UnifiedSBandSystem :> HardwareComponent {
		doc /* The unified S-band radio system. It ties the signals for tracking, telemetry, voice, television and command into one radio carrier. Source: CH lines 6333-6336. The instrument unit and the spacecraft each carry one (A10 lines 1546-1547 and A12 lines 12484-12491). */
	}

	part def VHFTransceiver :> HardwareComponent {
		doc /* The very high frequency (VHF) radio for voice communication. The Lunar Module has VHF capability (A10 lines 4005-4007). The recovery forces had VHF voice contact with the Command Module (CH line 17243). */
	}

	part def HighGainAntenna :> HardwareComponent {
		doc /* A directional S-band antenna that points at the Earth. The model uses this name for the steerable S-band antenna of the Lunar Module. Source: CH line 7753. */
	}

	part def LandingRadar :> HardwareComponent {
		doc /* The landing radar of the Lunar Module descent stage. It is tied into the guidance and navigation system. The antenna is on the underside of the descent stage. Source: CH lines 7398 and 8066-8072. The crew switched it on and checked it in lunar orbit, before the descent (CH lines 16511-16512). */
	}

	part def RendezvousRadar :> HardwareComponent {
		doc /* The rendezvous radar of the Lunar Module ascent stage. Source: A10 lines 4005-4007, CH lines 8066-8070. */
	}

	part def LVDC :> HardwareComponent {
		doc /* The Launch Vehicle Digital Computer, in the instrument unit. It controls the Saturn V during the whole flight, from just before liftoff. The computer is the hardware. The flight program runs on it (the part flightProgram). Source: SBS lines 164-166 and A10 lines 1224-1230. */

		port stage1ControlPort : ControlPort {
			doc /* The control port for the S-IC. The computer controls the stages through the ports of the instrument unit. The part lvdc of SaturnVInstrumentUnit binds this port to the port stage1ControlPort of the unit. Source: SBS lines 164-166 (the LVDC controls the Saturn V throughout its flight). */
		}
		port stage2ControlPort : ControlPort {
			doc /* The control port for the S-II. See stage1ControlPort. */
		}
		port stage3ControlPort : ControlPort {
			doc /* The control port for the S-IVB. See stage1ControlPort. */
		}
		part flightProgram : LVDCFlightProgram[1] {
			doc /* Assumption: only documents describe the flight program of the LVDC, because its source code is lost. See LVDCFlightProgram in TechnicalSoftwarePackage. */
		}
	}


	part def LaunchComplex39A :> System, LaunchOperationsSystem {
		doc /* The launch facilities of Launch Complex 39 at the Kennedy Space Center that served the launch of Apollo 11. They have Pad 39A, the mobile launcher and the launch control center. The Saturn V launches took place at Launch Complex 39, and the launch pad of Apollo 11 was Pad 39A. Source: CH line 12126, SBS line 851. The launch control center had the control of the launch until the launch vehicle cleared the tower. Source: CH lines 18117-18118. */
	}

	part def MissionControlCenter :> System, MissionOperationsSystem {
		doc /* The Mission Control Center in Houston. It took the control of the flight when the launch vehicle cleared the tower. Source: CH lines 18117-18119. */
	}

	part def MSFNGroundStations :> System, DataTransmissionNetwork {
		doc /* The tracking stations of the Manned Space Flight Network. They keep the radio link with the spacecraft. */
	}

	part def RecoveryShip :> System, RecoveryOperationsSystem {
		doc /* The recovery ship of Apollo 11, the aircraft carrier U.S.S. Hornet. It took the crew and the Command Module aboard after the splashdown. Source: CH lines 17242-17248. */
	}

	part def MobileQuarantineFacility :> System, QuarantineOperationsSystem {
		doc /* The mobile quarantine facility. The crew went into it on the recovery ship. It went to Houston with the crew and the sample containers. Source: CH lines 17249 and 19002-19004. */
	}

	part def LunarReceivingLaboratory :> System, SampleCurationSystem {
		doc /* The Lunar Receiving Laboratory in Houston. It was a quarantine facility and a place to store and study the lunar samples. Source: CH lines 15218-15220 and 16105-16110. */
	}

	part def GroundSegment :> System {
		doc /* The Earth-based facilities that prepare, launch, track and recover the mission and receive the returned crew and samples. The ground segment is a constituent system of the Apollo 11 mission system. */
		part launchComplex39A : LaunchComplex39A;
		part missionControlCenter : MissionControlCenter;
		part msfnStations : MSFNGroundStations;
		part recoveryShip : RecoveryShip;
		part mobileQuarantineFacility : MobileQuarantineFacility;
		part lunarReceivingLaboratory : LunarReceivingLaboratory;
	}
}