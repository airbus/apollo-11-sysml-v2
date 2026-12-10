//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package TechnicalBehaviorPackage {

	doc /* State behavior of the technical parts. This package covers the flight from the S-IC ignition command (T-8.9 s) to the extraction of the docked Command, Service and Lunar Modules from the S-IVB. It includes the translunar injection (TLI) burn of the S-IVB and the transposition and docking maneuver after it.

		The package adds behavior to the existing hardware definitions. It does not change them. Each behavior definition specializes a hardware definition (for example SICStageBehavior specializes 'S-IC'), adds only the attributes that the state machine needs, and owns its state definition. The assembly LaunchToTLIAssembly connects the behavior parts through the same control interface (GuidanceInterface) that SaturnV uses.

		The package has these limits:
		- The state machines have no continuous dynamics. Thrust and propellant do not change with time. The states assign model values at the events (assign actions).
		- A command is an item type of its own (IgniteCommand, CutoffCommand and so on). Each command type fixes the attribute command of StageCommand to one value of StageCommandKind.
		- Each delay of the sequencer is a literal number in an accept after trigger. Each number is the difference of two event times (GET, seconds). The sum of all numbers is the GET of the last event minus the GET of the first event (15428.0 s).
		- The clock of the state machines is the Ground Elapsed Time (GET) plus 8.9 s. Clock 0 s is the S-IC ignition command (GET -8.9 s). Liftoff is at clock 8.9 s.

		Event times come from these sources: SBS = Saturn_V_Step-by-Step_Final.txt, CH = chariots-for-apollo-a-history-of-manned-lunar-spacecraft.txt, A12 = a12_sa507-flightmanual.txt, and the snapshots of Execution/Apollo11MissionExecutionPackage.sysml. The Chariots event table (CH lines 17195-17204) counts from range zero, and it gives liftoff at 00:00:00.6. The model uses GET 0 s for liftoff, as the execution package does. The difference is below 1 s. */

	private import Views::*;
	private import SI::*;
	private import TechnicalComponentsPackage::*;
	private import TechnicalPortsPackage::*;


	enum def StageCommandKind {
		doc /* The kind of a stage command. Ignite, Cutoff, Separate, Jettison and Restart are the main kinds. Release, Chilldown and Ullage are added for the steps of the S-IC liftoff and of the S-IVB restart sequence. Transpose, Dock and Extract are added for the transposition, docking and extraction after TLI. */
		enum Ignite;
		enum Cutoff;
		enum Separate;
		enum Jettison;
		enum Restart;
		enum Release;
		enum Chilldown;
		enum Ullage;
		enum Transpose;
		enum Dock;
		enum Extract;
	}

	item def StageCommand :> CommandSignal {
		doc /* A command from the sequencer to a stage, to the launch escape system or to the Command and Service Module. The attribute command says what the receiver must do. The meaning also depends on the state of the receiver: the second Cutoff of the S-IC, for example, is the outboard engine cutoff. */
		attribute command : StageCommandKind;
	}

	item def IgniteCommand :> StageCommand { attribute :>> command = StageCommandKind::Ignite; }
	item def CutoffCommand :> StageCommand { attribute :>> command = StageCommandKind::Cutoff; }
	item def SeparateCommand :> StageCommand { attribute :>> command = StageCommandKind::Separate; }
	item def JettisonCommand :> StageCommand { attribute :>> command = StageCommandKind::Jettison; }
	item def RestartCommand :> StageCommand { attribute :>> command = StageCommandKind::Restart; }
	item def ReleaseCommand :> StageCommand { attribute :>> command = StageCommandKind::Release; }
	item def ChilldownCommand :> StageCommand { attribute :>> command = StageCommandKind::Chilldown; }
	item def UllageCommand :> StageCommand { attribute :>> command = StageCommandKind::Ullage; }
	item def TransposeCommand :> StageCommand { attribute :>> command = StageCommandKind::Transpose; }
	item def DockCommand :> StageCommand { attribute :>> command = StageCommandKind::Dock; }
	item def ExtractCommand :> StageCommand { attribute :>> command = StageCommandKind::Extract; }

	item def StageStatus :> TelemetryData {
		doc /* A status message from a stage to the instrument unit. A stage sends it each time it enters a state after Idle. The sequencer does not use it. */
	}

	item def ThrottleCommand :> CommandSignal {
		doc /* A throttle-up command to the descent engine (see DPSOperatingStates). */
	}

	item def PowerSourceSwitch :> CommandSignal {
		doc /* A command that switches the electrical power source of the Command and Service Module (see CSMElectricalPowerStates). */
	}


	part def InstrumentUnitBehavior :> SaturnVInstrumentUnit {
		doc /* The instrument unit with its launch sequence. */
		attribute towerCleared : ScalarValues::Boolean = false;
		port spacecraftControlPort : ControlPort {
			doc /* A shortcut for the crew. The crew flies the transposition and the docking. The model has no crew behavior, so the sequencer sends the commands to the Command and Service Module. */
		}
		port towerJettisonPort : ControlPort {
			doc /* A shortcut for the crew. The crew starts the tower jettison. The model has no crew behavior, so the sequencer sends the command to the launch escape system. */
		}

		state def LaunchSequencerStates {
			doc /* The launch sequence from the S-IC ignition command to the extraction of the spacecraft from the S-IVB. One state for each interval between two events. On entry, each state sends the command of the event that starts the interval. Each delay is the difference of two GET values (seconds). The sum of the delays is 15428.0 s = 15419.1 s - (-8.9 s). Supports CLR-R009 (IU command authority) and FLR-R007 (first stage thrust initiation). The S-IC ignition is a ground command (A12 line 14433). The sequencer sends it in place of the ground sequence, because the model has no port between the ground and a stage. */

			state IgnitionSequence {
				doc /* GET -8.9 s. Source: SBS lines 1991 and 3679, A12 line 14433. S-IC ignition command. */
				entry action sendIgnite { send new IgniteCommand() via stage1ControlPort; }
			}
			state TowerClearance {
				doc /* GET 0 s. Source: Execution snapshot atT0 (CH line 17195 gives 0.6 s from range zero). Liftoff: the hold-down arms release. */
				entry action sendRelease { send new ReleaseCommand() via stage1ControlPort; }
			}
			state FirstStageBoost {
				doc /* GET 10 s. Source: A12 line 2719 (tower clearance at +10 seconds). Control passes to Houston. No stage command. */
				entry action markTowerCleared { assign towerCleared := true; }
			}
			state SICCenterEngineCutoff {
				doc /* GET 135.2 s. Source: SBS lines 2736 and 4189 (center engine cutoff, +2m 15.2s), SBS line 396 (T+2m 15s). */
				entry action sendCenterCutoff { send new CutoffCommand() via stage1ControlPort; }
			}
			state SICOutboardEngineCutoff {
				doc /* GET 161.7 s. Source: CH lines 17196 and 17198 (S-IC outboard engine cutoff, 00:02:41.7). The execution snapshot atSICSeparation gives 162 s (rounded). */
				entry action sendOutboardCutoff { send new CutoffCommand() via stage1ControlPort; }
			}
			state FirstStaging {
				doc /* GET 162.3 s. Source: SBS lines 2485 and 2505 (S-IC/S-II separation command, +2m 42.3s). */
				entry action sendSeparateS1 { send new SeparateCommand() via stage1ControlPort; }
			}
			state SecondStageIgnition {
				doc /* GET 163.0 s. Source: Execution snapshot atSIIIgnition, CH line 17197 (S-II engine ignition command, 00:02:43.0). */
				entry action sendIgniteS2 { send new IgniteCommand() via stage2ControlPort; }
			}
			state TowerJettison {
				doc /* GET 197.9 s. Source: Execution snapshot atLaunchEscapeTowerJettison, CH line 17198 (00:03:17.9). */
				entry action sendJettison { send new JettisonCommand() via towerJettisonPort; }
			}
			state SIICenterEngineCutoff {
				doc /* GET 460.6 s. Source: SBS line 2679 (+7m 40.6s, S-II center engine cutoff). */
				entry action sendCenterCutoffS2 { send new CutoffCommand() via stage2ControlPort; }
			}
			state SIIOutboardEngineCutoff {
				doc /* GET 548.3 s. Source: CH lines 17199 and 17201 (S-II engine cutoff, 00:09:08.3). */
				entry action sendOutboardCutoffS2 { send new CutoffCommand() via stage2ControlPort; }
			}
			state SecondStaging {
				doc /* GET 549 s. Source: Execution snapshot atSIISeparation, SBS lines 2840 and 2890-2896 (+9m 9s, S-II/S-IVB separation command). */
				entry action sendSeparateS2 { send new SeparateCommand() via stage2ControlPort; }
			}
			state SIVBFirstBurn {
				doc /* GET 552.2 s. Source: CH lines 17200 and 17202 (S-IVB engine ignition command, 00:09:12.2). */
				entry action sendIgniteS3 { send new IgniteCommand() via stage3ControlPort; }
			}
			state ParkingOrbitCoast {
				doc /* GET 699.3 s. Source: Execution snapshot atParkingOrbitInsertion, CH line 17201 (S-IVB engine cutoff, 00:11:39.3). */
				entry action sendCutoffS3 { send new CutoffCommand() via stage3ControlPort; }
			}
			state RestartPreparation {
				doc /* GET 9278.2 s (2h 34m 38.2s). Source: SBS line 3155 (begin S-IVB restart preparations, start of Time Base 6). */
				entry action sendRestart { send new RestartCommand() via stage3ControlPort; }
			}
			state PropellantChilldown {
				doc /* GET 9527.2 s (2h 38m 47.2s). Source: SBS line 3205 (LOX chilldown pump on). */
				entry action sendChilldown { send new ChilldownCommand() via stage3ControlPort; }
			}
			state UllageBurn {
				doc /* GET 9774.5 s (2h 42m 54.5s). Source: SBS line 3221 (APS ullage engine ignition command). */
				entry action sendUllage { send new UllageCommand() via stage3ControlPort; }
			}
			state TLIBurn {
				doc /* GET 9856.2 s (2h 44m 16.2s). Source: Execution snapshot atTLI, SBS line 3272 (S-IVB second ignition), CH line 17202. */
				entry action sendIgniteTLI { send new IgniteCommand() via stage3ControlPort; }
			}
			state TLIComplete {
				doc /* GET 10203.1 s (2h 50m 3.1s). Source: Execution snapshot atTLIComplete, SBS line 3300 (S-IVB second cutoff command). */
				entry action sendCutoffTLI { send new CutoffCommand() via stage3ControlPort; }
			}
			state CSMSeparation {
				doc /* GET 11824.6 s (3h 17m 4.6s). Source: Execution snapshot atCSMSeparation (Chariots for Apollo, event table). The CSM separates from the S-IVB and the SLA panels, turns around and flies to the LM. The panels jettison before the separation. The model does not have this step. */
				entry action sendTranspose { send new TransposeCommand() via spacecraftControlPort; }
			}
			state CSMLMDocking {
				doc /* GET 12243.1 s (3h 24m 3.1s). Source: Execution snapshot atCSMLMDocking (Chariots for Apollo, event table, first docking). Soft dock. */
				entry action sendDock { send new DockCommand() via spacecraftControlPort; }
			}
			state SpacecraftExtraction {
				doc /* GET 15419.1 s (4h 16m 59.1s). Source: Execution snapshot atExtractionComplete (Chariots for Apollo, event table, spacecraft ejection). Final state. */
				entry action sendExtract { send new ExtractCommand() via spacecraftControlPort; send new ExtractCommand() via stage3ControlPort; }
			}

			transition first start then IgnitionSequence;
			transition first IgnitionSequence accept after 8.9 [SI::s] then TowerClearance;
			transition first TowerClearance accept after 10 [SI::s] then FirstStageBoost;
			transition first FirstStageBoost accept after 125.2 [SI::s] then SICCenterEngineCutoff;
			transition first SICCenterEngineCutoff accept after 26.5 [SI::s] then SICOutboardEngineCutoff;
			transition first SICOutboardEngineCutoff accept after 0.6 [SI::s] then FirstStaging;
			transition first FirstStaging accept after 0.7 [SI::s] then SecondStageIgnition;
			transition first SecondStageIgnition accept after 34.9 [SI::s] then TowerJettison;
			transition first TowerJettison accept after 262.7 [SI::s] then SIICenterEngineCutoff;
			transition first SIICenterEngineCutoff accept after 87.7 [SI::s] then SIIOutboardEngineCutoff;
			transition first SIIOutboardEngineCutoff accept after 0.7 [SI::s] then SecondStaging;
			transition first SecondStaging accept after 3.2 [SI::s] then SIVBFirstBurn;
			transition first SIVBFirstBurn accept after 147.1 [SI::s] then ParkingOrbitCoast;
			transition first ParkingOrbitCoast accept after 8578.9 [SI::s] then RestartPreparation;
			transition first RestartPreparation accept after 249 [SI::s] then PropellantChilldown;
			transition first PropellantChilldown accept after 247.3 [SI::s] then UllageBurn;
			transition first UllageBurn accept after 81.7 [SI::s] then TLIBurn;
			transition first TLIBurn accept after 346.9 [SI::s] then TLIComplete;
			transition first TLIComplete accept after 1621.5 [SI::s] then CSMSeparation;
			transition first CSMSeparation accept after 418.5 [SI::s] then CSMLMDocking;
			transition first CSMLMDocking accept after 3176 [SI::s] then SpacecraftExtraction;
		}

		exhibit state launchSequencer : LaunchSequencerStates;
	}


	part def SICStageBehavior :> 'S-IC' {
		doc /* The S-IC with the state machine of its flight. The values of the attributes thrust and propellantRemaining are the values of the model at the start of each state. The real thrust rises with altitude (SBS lines 2421-2422, up to 20 percent). The state machine does not model this. */
		attribute engineOn : ScalarValues::Boolean = false;
		attribute separated : ScalarValues::Boolean = false;
		attribute thrust :> ISQ::force = 0 [N];
		attribute thrustAtMainstage :> ISQ::force = engine1.thrustSeaLevel + engine2.thrustSeaLevel + engine3.thrustSeaLevel + engine4.thrustSeaLevel + engine5.thrustSeaLevel {
			doc /* Equal to the stage value thrustSeaLevel (the sum of the five F-1 sea-level values). */
		}
		attribute thrustAfterCenterCutoff :> ISQ::force = engine1.thrustSeaLevel + engine2.thrustSeaLevel + engine3.thrustSeaLevel + engine4.thrustSeaLevel {
			doc /* The four outboard engines. All five F-1 engines have the same value, so the choice of the center engine does not change the sum. */
		}
		attribute propellantRemaining :> ISQ::mass = propellantMass;

		state def SICStates {
			doc /* Supports CLR-R001 (S-IC engine configuration) and FLR-R007 (first stage thrust initiation). Commands come from the sequencer through controlPort. */
			state Idle;
			state IgnitionSequence {
				entry action startIgnition { assign engineOn := true; send new StageStatus() via controlPort; }
			}
			state Mainstage {
				entry action startMainstage { assign thrust := thrustAtMainstage; send new StageStatus() via controlPort; }
			}
			state CenterEngineCutoff {
				entry action cutCenterEngine { assign thrust := thrustAfterCenterCutoff; send new StageStatus() via controlPort; }
			}
			state OutboardCutoff {
				doc /* The residual propellant is about 40,000 lb of LOX ("almost") and 30,760 lb of fuel. Source: SBS lines 2463-2464. */
				entry action cutOutboardEngines { assign engineOn := false; assign thrust := 0 [N]; assign propellantRemaining := 70760 [USCustomaryUnits::lb]; send new StageStatus() via controlPort; }
			}
			state Separated {
				entry action separateStage { assign separated := true; send new StageStatus() via controlPort; }
			}

			transition first start then Idle;
			transition first Idle accept IgniteCommand via controlPort then IgnitionSequence;
			transition first IgnitionSequence accept ReleaseCommand via controlPort then Mainstage;
			transition first Mainstage accept CutoffCommand via controlPort then CenterEngineCutoff;
			transition first CenterEngineCutoff accept CutoffCommand via controlPort then OutboardCutoff;
			transition first OutboardCutoff accept SeparateCommand via controlPort then Separated;
		}

		exhibit state firstStage : SICStates;
	}


	part def SIIStageBehavior :> 'S-II' {
		doc /* The S-II with the state machine of its flight. The ignition transient of about 4 s (SBS lines 2545-2548) and the ullage motors are not modeled. The values of the attribute thrust are the vacuum values of the model. */
		attribute engineOn : ScalarValues::Boolean = false;
		attribute separated : ScalarValues::Boolean = false;
		attribute thrust :> ISQ::force = 0 [N];
		attribute thrustAtMainstage :> ISQ::force = engine1.thrustVacuum + engine2.thrustVacuum + engine3.thrustVacuum + engine4.thrustVacuum + engine5.thrustVacuum {
			doc /* Equal to the stage value thrustVacuum. */
		}
		attribute thrustAfterCenterCutoff :> ISQ::force = engine1.thrustVacuum + engine2.thrustVacuum + engine3.thrustVacuum + engine4.thrustVacuum {
			doc /* The four outboard engines. All five J-2 engines have the same value, so the choice of the center engine does not change the sum. */
		}

		state def SIIStates {
			doc /* Supports FLR-R009 (second stage thrust initiation) and CLR-R004 (S-II engine configuration). Commands come from the sequencer through controlPort. */
			state Idle;
			state Mainstage {
				entry action startMainstage { assign engineOn := true; assign thrust := thrustAtMainstage; send new StageStatus() via controlPort; }
			}
			state CenterEngineCutoff {
				entry action cutCenterEngine { assign thrust := thrustAfterCenterCutoff; send new StageStatus() via controlPort; }
			}
			state OutboardCutoff {
				entry action cutOutboardEngines { assign engineOn := false; assign thrust := 0 [N]; send new StageStatus() via controlPort; }
			}
			state Separated {
				entry action separateStage { assign separated := true; send new StageStatus() via controlPort; }
			}

			transition first start then Idle;
			transition first Idle accept IgniteCommand via controlPort then Mainstage;
			transition first Mainstage accept CutoffCommand via controlPort then CenterEngineCutoff;
			transition first CenterEngineCutoff accept CutoffCommand via controlPort then OutboardCutoff;
			transition first OutboardCutoff accept SeparateCommand via controlPort then Separated;
		}

		exhibit state secondStage : SIIStates;
	}


	part def SIVBStageBehavior :> 'S-IVB' {
		doc /* The S-IVB with the state machine of its flight from the first ignition to the end of the TLI burn. The values of the attribute thrust are the vacuum value of the model. The propellant dump after TLI has no event time in the sources for this interval. It is not modeled. */
		attribute engineOn : ScalarValues::Boolean = false;
		attribute spacecraftReleased : ScalarValues::Boolean = false;
		attribute thrust :> ISQ::force = 0 [N];
		attribute thrustAtBurn :> ISQ::force = engine.thrustVacuum {
			doc /* Equal to the stage value thrustVacuum (one J-2 engine). */
		}

		state def SIVBStates {
			doc /* Supports CLR-R007 (S-IVB restart capability in zero gravity). The state SpacecraftReleased follows the extraction of the docked spacecraft (the S-IVB evasive maneuver and the propellant dump are not modeled). Commands come from the sequencer through controlPort. The state Chilldown is the chilldown of the engine feed lines before the restart. The state Ullage is the settling burn of the APS ullage engines before the restart. */
			state Idle;
			state FirstBurn {
				entry action startFirstBurn { assign engineOn := true; assign thrust := thrustAtBurn; send new StageStatus() via controlPort; }
			}
			state Coast {
				entry action cutFirstBurn { assign engineOn := false; assign thrust := 0 [N]; send new StageStatus() via controlPort; }
			}
			state RestartPrep {
				entry action startRestartPreparation { send new StageStatus() via controlPort; }
			}
			state Chilldown {
				entry action startChilldown { send new StageStatus() via controlPort; }
			}
			state Ullage {
				entry action startUllage { send new StageStatus() via controlPort; }
			}
			state TLIBurn {
				entry action startTLIBurn { assign engineOn := true; assign thrust := thrustAtBurn; send new StageStatus() via controlPort; }
			}
			state Safed {
				entry action cutTLIBurn { assign engineOn := false; assign thrust := 0 [N]; send new StageStatus() via controlPort; }
			}
			state SpacecraftReleased {
				entry action releaseSpacecraft { assign spacecraftReleased := true; send new StageStatus() via controlPort; }
			}

			transition first start then Idle;
			transition first Idle accept IgniteCommand via controlPort then FirstBurn;
			transition first FirstBurn accept CutoffCommand via controlPort then Coast;
			transition first Coast accept RestartCommand via controlPort then RestartPrep;
			transition first RestartPrep accept ChilldownCommand via controlPort then Chilldown;
			transition first Chilldown accept UllageCommand via controlPort then Ullage;
			transition first Ullage accept IgniteCommand via controlPort then TLIBurn;
			transition first TLIBurn accept CutoffCommand via controlPort then Safed;
			transition first Safed accept ExtractCommand via controlPort then SpacecraftReleased;
		}

		exhibit state thirdStage : SIVBStates;
	}


	part def LaunchEscapeSystemBehavior :> ApolloLaunchEscapeSystem {
		doc /* The launch escape system with the state machine of its jettison. */
		attribute jettisoned : ScalarValues::Boolean = false;

		state def LaunchEscapeSystemStates {
			doc /* Supports CLR-R011 (LES jettison capability). The state Armed lasts from the launch to the tower jettison. The abort function (launch escape motor) is not modeled. */
			state Armed;
			state Jettisoned {
				entry action jettisonTower { assign jettisoned := true; }
			}

			transition first start then Armed;
			transition first Armed accept JettisonCommand via cmInterfacePort then Jettisoned;
		}

		exhibit state launchEscape : LaunchEscapeSystemStates;
	}


	part def CommandServiceModuleBehavior :> ApolloCommandServiceModule {
		doc /* The Command and Service Module with two state machines: the transposition and docking after TLI and the electrical power source. */
		port transpositionPort : ControlPort;
		attribute separated : ScalarValues::Boolean = false;
		attribute docked : ScalarValues::Boolean = false;
		attribute extracted : ScalarValues::Boolean = false;

		state def TranspositionStates {
			doc /* The transposition, docking and extraction of the Apollo 11 flight. Supports FLR-R023 (connection of two spacecraft modules) and CLR-R030 (probe and drogue docking mechanism). The CSM flies with the S-IVB until the separation, turns around, docks with the LM in the spacecraft adapter and pulls the LM out of the adapter. The commands come from the sequencer through transpositionPort. The model does not have the crew, the thrusters or the relative motion. */
			state Stowed;
			state Separated {
				entry action separateFromLaunchVehicle { assign separated := true; }
			}
			state Docked {
				entry action dockWithLM { assign docked := true; }
			}
			state Extracted {
				entry action extractFromLaunchVehicle { assign extracted := true; }
			}

			transition first start then Stowed;
			transition first Stowed accept TransposeCommand via transpositionPort then Separated;
			transition first Separated accept DockCommand via transpositionPort then Docked;
			transition first Docked accept ExtractCommand via transpositionPort then Extracted;
		}

		exhibit state transposition : TranspositionStates;



		state def CSMElectricalPowerStates {
			doc /* Supports CLR-R017 (SM power generation). The fuel cells in the Service Module give the main power. The batteries give power at critical times. After the jettison of the Service Module, three entry batteries in the Command Module give the power until splashdown. Source: SBS lines 531-536. */
			state FuelCellsOnline;
			state BatteryBackup;
			state EntryBatteries;

			transition first start then FuelCellsOnline;
			transition first FuelCellsOnline accept PowerSourceSwitch then BatteryBackup;
			transition first BatteryBackup accept PowerSourceSwitch then FuelCellsOnline;
			transition first FuelCellsOnline accept SeparateCommand then EntryBatteries;
			transition first BatteryBackup accept SeparateCommand then EntryBatteries;
		}

		exhibit state electricalPower : CSMElectricalPowerStates;
	}

	part def DescentStageBehavior :> LunarModuleDescentStage {
		doc /* The descent stage with the state machine of the descent engine. The powered descent is after TLI, so the launch sequence does not use it. */

		state def DPSOperatingStates {
			doc /* Supports CLR-R057 (DPS throttling range, 10 to 100 percent). The throttle advance from 10 percent to maximum thrust took 26 seconds. Source: CH lines 16529-16535. */
			state Off;
			state Ignition;
			state Throttle10;
			state ThrottleRange;
			state FullThrust;
			state Cutoff;

			transition first start then Off;
			transition first Off accept IgniteCommand then Ignition;
			transition first Ignition then Throttle10;
			transition first Throttle10 accept ThrottleCommand then ThrottleRange;
			transition first ThrottleRange accept after 26 [SI::s] then FullThrust;
			transition first FullThrust accept CutoffCommand then Cutoff;
			transition first ThrottleRange accept CutoffCommand then Cutoff;
		}

		exhibit state descentEngine : DPSOperatingStates;
	}


	part def LaunchToTLIAssembly {
		doc /* The assembly of the launch sequence: the launch vehicle stages, the instrument unit, the launch escape system and the Command and Service Module, with the control connections of SaturnV. It is not part of the system model and has no mass. */
		part instrumentUnit : InstrumentUnitBehavior;
		part stage1 : SICStageBehavior;
		part stage2 : SIIStageBehavior;
		part stage3 : SIVBStageBehavior;
		part launchEscapeSystem : LaunchEscapeSystemBehavior;
		part commandServiceModule : CommandServiceModuleBehavior {
			doc /* Rides to TLI. Its transposition machine runs after TLI. */
		}
		part descentStage : DescentStageBehavior {
			doc /* Rides to TLI in the spacecraft adapter. Its machine stays in Off. */
		}

		interface iuToStage1 : GuidanceInterface connect instrumentUnit.stage1ControlPort to stage1.controlPort;
		interface iuToStage2 : GuidanceInterface connect instrumentUnit.stage2ControlPort to stage2.controlPort;
		interface iuToStage3 : GuidanceInterface connect instrumentUnit.stage3ControlPort to stage3.controlPort;
		connect instrumentUnit.towerJettisonPort to launchEscapeSystem.cmInterfacePort;
		connect instrumentUnit.spacecraftControlPort to commandServiceModule.transpositionPort;
	}

	view LaunchSequencerStatesView {
		expose InstrumentUnitBehavior::LaunchSequencerStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view SICStatesView {
		expose SICStageBehavior::SICStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view SIIStatesView {
		expose SIIStageBehavior::SIIStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view SIVBStatesView {
		expose SIVBStageBehavior::SIVBStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view LaunchEscapeSystemStatesView {
		expose LaunchEscapeSystemBehavior::LaunchEscapeSystemStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view CSMElectricalPowerStatesView {
		expose CommandServiceModuleBehavior::CSMElectricalPowerStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view DPSOperatingStatesView {
		expose DescentStageBehavior::DPSOperatingStates::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view LaunchToTLIAssemblyView {
		expose LaunchToTLIAssembly::*;
		render asInterconnectionDiagram;
		filter @SysML::PartUsage;
	}

}
