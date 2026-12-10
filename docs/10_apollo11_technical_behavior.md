# Apollo 11 Mission: Technical Behavior


## 1. Introduction

This document describes the behavior of the Apollo 11 technical parts as state machines. It covers the flight from the S-IC ignition command to the end of the translunar injection (TLI) burn of the S-IVB. Two machines (the Command and Service Module power source and the descent engine) are not simulated. They are part of the model but are not used before TLI.

The behavior definitions add state machines to the existing hardware definitions. They do not change the hardware.

**Limits of the model:**

* There are no continuous dynamics. Thrust and propellant mass do not change with time. A state gives the values at the start of the state.
* A command is an item type of its own. A transition accepts one command type.
* The launch sequencer uses a delay between two events. The time of each state is the sum of the delays.
* The simulation clock is the Ground Elapsed Time (GET) plus 8.9 s. Clock 0 s is the S-IC ignition command. Liftoff is at clock 8.9 s (GET 0 s).

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Command Signals

The instrument unit sends these commands to the stages and to the launch escape system.

| Command | Kind | Description |
|---------|------|-------------|
| **IgniteCommand** | Ignite |  |
| **CutoffCommand** | Cutoff |  |
| **SeparateCommand** | Separate |  |
| **JettisonCommand** | Jettison |  |
| **RestartCommand** | Restart |  |
| **ReleaseCommand** | Release |  |
| **ChilldownCommand** | Chilldown |  |
| **UllageCommand** | Ullage |  |
| **TransposeCommand** | Transpose |  |
| **DockCommand** | Dock |  |
| **ExtractCommand** | Extract |  |

Other signals:

| Signal | Description |
|--------|-------------|
| **StageStatus** | A status message from a stage to the instrument unit. A stage sends it each time it enters a state after Idle. The sequencer does not use it. |
| **ThrottleCommand** | A throttle-up command to the descent engine (see DPSOperatingStates). |
| **PowerSourceSwitch** | A command that switches the electrical power source of the Command and Service Module (see CSMElectricalPowerStates). |


## 3. Simulation Assembly

The assembly `LaunchToTLIAssembly` connects the instrument unit to the three stages and to the launch escape system through the same control interface as the Saturn V model. It is a simulation assembly. It is not part of the system model and has no mass.

![Launch to TLI simulation assembly](../diagrams/LaunchToTLIAssemblyView.svg)

The behavior parts of the assembly:

| Behavior part | Specializes | Description |
|---------------|-------------|-------------|
| <a id="InstrumentUnitBehavior"></a>**InstrumentUnitBehavior** | SaturnVInstrumentUnit | The instrument unit with its launch sequence. |
| <a id="SICStageBehavior"></a>**SICStageBehavior** | S-IC | The S-IC with the state machine of its flight. The values of the attributes thrust and propellantRemaining are the values of the model at the start of each state. The real thrust rises with altitude (SBS lines 2421-2422, up to 20 percent). The state machine does not model this. |
| <a id="SIIStageBehavior"></a>**SIIStageBehavior** | S-II | The S-II with the state machine of its flight. The ignition transient of about 4 s (SBS lines 2545-2548) and the ullage motors are not modeled. The values of the attribute thrust are the vacuum values of the model. |
| <a id="SIVBStageBehavior"></a>**SIVBStageBehavior** | S-IVB | The S-IVB with the state machine of its flight from the first ignition to the end of the TLI burn. The values of the attribute thrust are the vacuum value of the model. The propellant dump after TLI has no event time in the sources for this interval. It is not modeled. |
| <a id="LaunchEscapeSystemBehavior"></a>**LaunchEscapeSystemBehavior** | ApolloLaunchEscapeSystem | The launch escape system with the state machine of its jettison. |
| <a id="CommandServiceModuleBehavior"></a>**CommandServiceModuleBehavior** | ApolloCommandServiceModule | The Command and Service Module with two state machines: the transposition and docking after TLI and the electrical power source. |
| <a id="DescentStageBehavior"></a>**DescentStageBehavior** | LunarModuleDescentStage | The descent stage with the state machine of the descent engine. The powered descent is after TLI, so the launch sequence does not use it. |


## 4. State Machines


### <a id="LaunchSequencerStates"></a>LaunchSequencerStates

The launch sequence from the S-IC ignition command to the extraction of the spacecraft from the S-IVB. One state for each interval between two events. On entry, each state sends the command of the event that starts the interval. Each delay is the difference of two GET values (seconds). The sum of the delays is 15428.0 s = 15419.1 s - (-8.9 s). Supports CLR-R009 (IU command authority) and FLR-R007 (first stage thrust initiation). The S-IC ignition is a ground command (A12 line 14433). The sequencer sends it in place of the ground sequence, because the model has no port between the ground and a stage.

![LaunchSequencerStates](../diagrams/LaunchSequencerStatesView.svg)

**Supports:** [FLR-R007](./05_apollo11_functional_requirements.md#Stage1ThrustInitiationRequirement), [CLR-R009](./08_apollo11_technical_requirements.md#IUCommandAuthority)

**States**

| State | Clock [s] | GET [s] | Entry effect |
|-------|-----------|---------|--------------|
| IgnitionSequence | 0 | -8.9 | send IgniteCommand via stage1ControlPort |
| TowerClearance | 8.9 | 0 | send ReleaseCommand via stage1ControlPort |
| FirstStageBoost | 18.9 | 10 | assign towerCleared := true |
| SICCenterEngineCutoff | 144.1 | 135.2 | send CutoffCommand via stage1ControlPort |
| SICOutboardEngineCutoff | 170.6 | 161.7 | send CutoffCommand via stage1ControlPort |
| FirstStaging | 171.2 | 162.3 | send SeparateCommand via stage1ControlPort |
| SecondStageIgnition | 171.9 | 163 | send IgniteCommand via stage2ControlPort |
| TowerJettison | 206.8 | 197.9 | send JettisonCommand via towerJettisonPort |
| SIICenterEngineCutoff | 469.5 | 460.6 | send CutoffCommand via stage2ControlPort |
| SIIOutboardEngineCutoff | 557.2 | 548.3 | send CutoffCommand via stage2ControlPort |
| SecondStaging | 557.9 | 549 | send SeparateCommand via stage2ControlPort |
| SIVBFirstBurn | 561.1 | 552.2 | send IgniteCommand via stage3ControlPort |
| ParkingOrbitCoast | 708.2 | 699.3 | send CutoffCommand via stage3ControlPort |
| RestartPreparation | 9287.1 | 9278.2 | send RestartCommand via stage3ControlPort |
| PropellantChilldown | 9536.1 | 9527.2 | send ChilldownCommand via stage3ControlPort |
| UllageBurn | 9783.4 | 9774.5 | send UllageCommand via stage3ControlPort |
| TLIBurn | 9865.1 | 9856.2 | send IgniteCommand via stage3ControlPort |
| TLIComplete | 10212 | 10203.1 | send CutoffCommand via stage3ControlPort |
| CSMSeparation | 11833.5 | 11824.6 | send TransposeCommand via spacecraftControlPort |
| CSMLMDocking | 12252 | 12243.1 | send DockCommand via spacecraftControlPort |
| SpacecraftExtraction | 15428 | 15419.1 | send ExtractCommand via spacecraftControlPort; send ExtractCommand via stage3ControlPort |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | IgnitionSequence |
| IgnitionSequence | after 8.9 s | TowerClearance |
| TowerClearance | after 10 s | FirstStageBoost |
| FirstStageBoost | after 125.2 s | SICCenterEngineCutoff |
| SICCenterEngineCutoff | after 26.5 s | SICOutboardEngineCutoff |
| SICOutboardEngineCutoff | after 0.6 s | FirstStaging |
| FirstStaging | after 0.7 s | SecondStageIgnition |
| SecondStageIgnition | after 34.9 s | TowerJettison |
| TowerJettison | after 262.7 s | SIICenterEngineCutoff |
| SIICenterEngineCutoff | after 87.7 s | SIIOutboardEngineCutoff |
| SIIOutboardEngineCutoff | after 0.7 s | SecondStaging |
| SecondStaging | after 3.2 s | SIVBFirstBurn |
| SIVBFirstBurn | after 147.1 s | ParkingOrbitCoast |
| ParkingOrbitCoast | after 8578.9 s | RestartPreparation |
| RestartPreparation | after 249 s | PropellantChilldown |
| PropellantChilldown | after 247.3 s | UllageBurn |
| UllageBurn | after 81.7 s | TLIBurn |
| TLIBurn | after 346.9 s | TLIComplete |
| TLIComplete | after 1621.5 s | CSMSeparation |
| CSMSeparation | after 418.5 s | CSMLMDocking |
| CSMLMDocking | after 3176 s | SpacecraftExtraction |

### <a id="SICStates"></a>SICStates

Supports CLR-R001 (S-IC engine configuration) and FLR-R007 (first stage thrust initiation). Commands come from the sequencer through controlPort.

![SICStates](../diagrams/SICStatesView.svg)

**Supports:** [FLR-R007](./05_apollo11_functional_requirements.md#Stage1ThrustInitiationRequirement), [CLR-R001](./08_apollo11_technical_requirements.md#SICEngineConfiguration)

**States**

| State | Entry effect |
|-------|--------------|
| Idle |  |
| IgnitionSequence | assign engineOn := true; send StageStatus via controlPort |
| Mainstage | assign thrust := thrustAtMainstage; send StageStatus via controlPort |
| CenterEngineCutoff | assign thrust := thrustAfterCenterCutoff; send StageStatus via controlPort |
| OutboardCutoff | assign engineOn := false; assign thrust := 0 newton; assign propellantRemaining := 70760 pound (avoirdupois); send StageStatus via controlPort |
| Separated | assign separated := true; send StageStatus via controlPort |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | Idle |
| Idle | IgniteCommand | IgnitionSequence |
| IgnitionSequence | ReleaseCommand | Mainstage |
| Mainstage | CutoffCommand | CenterEngineCutoff |
| CenterEngineCutoff | CutoffCommand | OutboardCutoff |
| OutboardCutoff | SeparateCommand | Separated |

### <a id="SIIStates"></a>SIIStates

Supports FLR-R009 (second stage thrust initiation) and CLR-R004 (S-II engine configuration). Commands come from the sequencer through controlPort.

![SIIStates](../diagrams/SIIStatesView.svg)

**Supports:** [FLR-R009](./05_apollo11_functional_requirements.md#Stage2ThrustInitiationRequirement), [CLR-R004](./08_apollo11_technical_requirements.md#SIIEngineConfiguration)

**States**

| State | Entry effect |
|-------|--------------|
| Idle |  |
| Mainstage | assign engineOn := true; assign thrust := thrustAtMainstage; send StageStatus via controlPort |
| CenterEngineCutoff | assign thrust := thrustAfterCenterCutoff; send StageStatus via controlPort |
| OutboardCutoff | assign engineOn := false; assign thrust := 0 newton; send StageStatus via controlPort |
| Separated | assign separated := true; send StageStatus via controlPort |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | Idle |
| Idle | IgniteCommand | Mainstage |
| Mainstage | CutoffCommand | CenterEngineCutoff |
| CenterEngineCutoff | CutoffCommand | OutboardCutoff |
| OutboardCutoff | SeparateCommand | Separated |

### <a id="SIVBStates"></a>SIVBStates

Supports CLR-R007 (S-IVB restart capability in zero gravity). The state SpacecraftReleased follows the extraction of the docked spacecraft (the S-IVB evasive maneuver and the propellant dump are not modeled). Commands come from the sequencer through controlPort. The state Chilldown is the chilldown of the engine feed lines before the restart. The state Ullage is the settling burn of the APS ullage engines before the restart.

![SIVBStates](../diagrams/SIVBStatesView.svg)

**Supports:** [CLR-R007](./08_apollo11_technical_requirements.md#SIVBRestartCapability)

**States**

| State | Entry effect |
|-------|--------------|
| Idle |  |
| FirstBurn | assign engineOn := true; assign thrust := thrustAtBurn; send StageStatus via controlPort |
| Coast | assign engineOn := false; assign thrust := 0 newton; send StageStatus via controlPort |
| RestartPrep | send StageStatus via controlPort |
| Chilldown | send StageStatus via controlPort |
| Ullage | send StageStatus via controlPort |
| TLIBurn | assign engineOn := true; assign thrust := thrustAtBurn; send StageStatus via controlPort |
| Safed | assign engineOn := false; assign thrust := 0 newton; send StageStatus via controlPort |
| SpacecraftReleased | assign spacecraftReleased := true; send StageStatus via controlPort |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | Idle |
| Idle | IgniteCommand | FirstBurn |
| FirstBurn | CutoffCommand | Coast |
| Coast | RestartCommand | RestartPrep |
| RestartPrep | ChilldownCommand | Chilldown |
| Chilldown | UllageCommand | Ullage |
| Ullage | IgniteCommand | TLIBurn |
| TLIBurn | CutoffCommand | Safed |
| Safed | ExtractCommand | SpacecraftReleased |

### <a id="LaunchEscapeSystemStates"></a>LaunchEscapeSystemStates

Supports CLR-R011 (LES jettison capability). The state Armed lasts from the launch to the tower jettison. The abort function (launch escape motor) is not modeled.

![LaunchEscapeSystemStates](../diagrams/LaunchEscapeSystemStatesView.svg)

**Supports:** [CLR-R011](./08_apollo11_technical_requirements.md#LESJettisonCapability)

**States**

| State | Entry effect |
|-------|--------------|
| Armed |  |
| Jettisoned | assign jettisoned := true |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | Armed |
| Armed | JettisonCommand | Jettisoned |

### <a id="TranspositionStates"></a>TranspositionStates

The transposition, docking and extraction of the Apollo 11 flight. Supports FLR-R023 (connection of two spacecraft modules) and CLR-R030 (probe and drogue docking mechanism). The CSM flies with the S-IVB until the separation, turns around, docks with the LM in the spacecraft adapter and pulls the LM out of the adapter. The commands come from the sequencer through transpositionPort. The model does not have the crew, the thrusters or the relative motion.

**Supports:** [FLR-R023](./05_apollo11_functional_requirements.md#ModuleConnectionRequirement), [CLR-R030](./08_apollo11_technical_requirements.md#CMDockingMechanism)

**States**

| State | Entry effect |
|-------|--------------|
| Stowed |  |
| Separated | assign separated := true |
| Docked | assign docked := true |
| Extracted | assign extracted := true |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | Stowed |
| Stowed | TransposeCommand | Separated |
| Separated | DockCommand | Docked |
| Docked | ExtractCommand | Extracted |

### <a id="CSMElectricalPowerStates"></a>CSMElectricalPowerStates

Supports CLR-R017 (SM power generation). The fuel cells in the Service Module give the main power. The batteries give power at critical times. After the jettison of the Service Module, three entry batteries in the Command Module give the power until splashdown. Source: SBS lines 531-536.

![CSMElectricalPowerStates](../diagrams/CSMElectricalPowerStatesView.svg)

**Supports:** [CLR-R017](./08_apollo11_technical_requirements.md#SMPowerGeneration)

**States**

| State | Entry effect |
|-------|--------------|
| FuelCellsOnline |  |
| BatteryBackup |  |
| EntryBatteries |  |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | FuelCellsOnline |
| FuelCellsOnline | PowerSourceSwitch | BatteryBackup |
| BatteryBackup | PowerSourceSwitch | FuelCellsOnline |
| FuelCellsOnline | SeparateCommand | EntryBatteries |
| BatteryBackup | SeparateCommand | EntryBatteries |

### <a id="DPSOperatingStates"></a>DPSOperatingStates

Supports CLR-R057 (DPS throttling range, 10 to 100 percent). The throttle advance from 10 percent to maximum thrust took 26 seconds. Source: CH lines 16529-16535.

![DPSOperatingStates](../diagrams/DPSOperatingStatesView.svg)

**Supports:** [CLR-R057](./08_apollo11_technical_requirements.md#DPSThrottlingRange)

**States**

| State | Entry effect |
|-------|--------------|
| Off |  |
| Ignition |  |
| Throttle10 |  |
| ThrottleRange |  |
| FullThrust |  |
| Cutoff |  |

**Transitions**

| From | Trigger | To |
|------|---------|----|
| start | — | Off |
| Off | IgniteCommand | Ignition |
| Ignition | — | Throttle10 |
| Throttle10 | ThrottleCommand | ThrottleRange |
| ThrottleRange | after 26 s | FullThrust |
| FullThrust | CutoffCommand | Cutoff |
| ThrottleRange | CutoffCommand | Cutoff |


## 5. Coverage Summary

| Metric | Count |
|--------|-------|
| State machines | 8 |
| States | 56 |
| Transitions | 59 |
