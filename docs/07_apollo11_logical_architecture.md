# Apollo 11 Mission: Logical Architecture


## 1. Introduction

This document defines the Logical Components (LC) that partition the Apollo 11 mission system into technology-neutral subsystems, and shows which system functions are allocated to each component.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Logical Components

The following logical components group the mission functions into coherent subsystems.

![Apollo 11 Logical Architecture](../diagrams/LogicalComponentsView.svg)

| Component | Description |
|-----------|-------------|
| <a id="LaunchSystem"></a>**LaunchSystem** | This system's sole purpose is to propel the payload from Earth's surface onto a precise path to the Moon. It is responsible for all functions related to ascent and injection into a translunar trajectory. |
| <a id="CommandServiceModuleSystem"></a>**CommandServiceModuleSystem** | The orbiting vehicle of the Apollo spacecraft. It carries the crew to the Moon and back. It provides the propulsion for lunar orbit insertion and transearth injection, latches to the Lunar Module, extracts it from the launch vehicle, returns the crew through the atmosphere and lands in the ocean. |
| <a id="LunarModuleSystem"></a>**LunarModuleSystem** | The landing vehicle of the Apollo spacecraft. It separates from the orbiter, descends to the surface, supports the surface stay, ascends, rendezvous with the orbiter and discards the ascent stage. |
| <a id="GuidanceNavigationAndControlSystem"></a>**GuidanceNavigationAndControlSystem** | The guidance, navigation and control of both spacecraft vehicles. It keeps the navigation state, aligns the inertial platform, calculates the course corrections and rendezvous maneuvers, processes the landing radar data and guides the atmospheric entry. |
| <a id="EnvironmentalControlAndPowerSystem"></a>**EnvironmentalControlAndPowerSystem** | The life support, thermal control and electrical power of the spacecraft vehicles. |
| <a id="Spacecraft"></a>**Spacecraft** | This system comprises the vehicles that travel to, operate at, and return from the Moon. It handles all functions related to in-space travel, landing, and returning through Earth's atmosphere. It has no function of its own. The functions are allocated to the four parts. |
| <a id="LaunchOperationsSystem"></a>**LaunchOperationsSystem** | The Earth-based facilities and personnel that prepare the vehicle and the crew and control the launch until the launch vehicle clears the tower. |
| <a id="MissionOperationsSystem"></a>**MissionOperationsSystem** | The Earth-based facilities and personnel that control the flight after the launch. They watch the telemetry and decide on the main steps of the mission. |
| <a id="RecoveryOperationsSystem"></a>**RecoveryOperationsSystem** | The forces that take the crew and the Command Module out of the sea after the splashdown. |
| <a id="QuarantineOperationsSystem"></a>**QuarantineOperationsSystem** | The facility that keeps the returned crew in quarantine. |
| <a id="SampleCurationSystem"></a>**SampleCurationSystem** | The facility that receives, stores and studies the returned lunar samples. |
| <a id="GroundSupportSystem"></a>**GroundSupportSystem** | This system is the Earth-based infrastructure and personnel that manage, control, and support the mission from start to finish. It has one logical component for each group of ground functions. The functions are allocated to these components, so that a ground facility does not take the functions of other facilities. |
| <a id="DataTransmissionNetwork"></a>**DataTransmissionNetwork** | The system to relay and transmit data between the SoS elements. |
| <a id="EVASystem"></a>**EVASystem** | This system consists of the personal equipment required for an astronaut to live and work in the vacuum of space on the lunar surface. |
| <a id="Crew"></a>**Crew** | This system represents the human operators who pilot the spacecraft, conduct experiments, and make real-time decisions. |


## 3. Function-to-Logical-Component Allocation

Each system function is allocated to the logical component responsible for its execution.

| Function | Allocated to Component |
|----------|----------------------|
| [PerformPropellantLoading](#PerformPropellantLoading) | [LaunchOperationsSystem](#LaunchOperationsSystem) |
| [PerformCrewIngress](#PerformCrewIngress) | [LaunchOperationsSystem](#LaunchOperationsSystem) |
| [ExecuteTerminalCountdown](#ExecuteTerminalCountdown) | [LaunchOperationsSystem](#LaunchOperationsSystem) |
| [ProvideStage1Thrust](#ProvideStage1Thrust) | [LaunchSystem](#LaunchSystem) |
| [ProvideStage2Thrust](#ProvideStage2Thrust) | [LaunchSystem](#LaunchSystem) |
| [ProvideOrbitInsertionThrust](#ProvideOrbitInsertionThrust) | [LaunchSystem](#LaunchSystem) |
| [SeparateSpentStage](#SeparateSpentStage) | [LaunchSystem](#LaunchSystem) |
| [GuideAscentTrajectory](#GuideAscentTrajectory) | [LaunchSystem](#LaunchSystem) |
| [ObserveAscentDataFromCockpit](#ObserveAscentDataFromCockpit) | [Crew](#Crew) |
| [AnalyzeLaunchTelemetryFromGround](#AnalyzeLaunchTelemetryFromGround) | [LaunchOperationsSystem](#LaunchOperationsSystem) |
| [VerifyReadinessForTranslunarInjection](#VerifyReadinessForTranslunarInjection) | [MissionOperationsSystem](#MissionOperationsSystem), [Crew](#Crew) |
| [ProvideTranslunarInjectionThrust](#ProvideTranslunarInjectionThrust) | [LaunchSystem](#LaunchSystem) |
| [ControlTranslunarInjectionBurn](#ControlTranslunarInjectionBurn) | [LaunchSystem](#LaunchSystem) |
| [ExecuteTranspositionManeuver](#ExecuteTranspositionManeuver) | [Crew](#Crew) |
| [ExtractLanderFromLaunchVehicle](#ExtractLanderFromLaunchVehicle) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [DisposeOfUpperStage](#DisposeOfUpperStage) | [LaunchSystem](#LaunchSystem) |
| [ProvideAttitudeControlThrust](#ProvideAttitudeControlThrust) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [MechanicallyLatchModules](#MechanicallyLatchModules) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [UpdateNavigationState](#UpdateNavigationState) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [CalculateCourseCorrection](#CalculateCourseCorrection) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [ExecuteCourseCorrectionBurn](#ExecuteCourseCorrectionBurn) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [MonitorOnboardSystems](#MonitorOnboardSystems) | [Crew](#Crew) |
| [MonitorDownlinkedTelemetry](#MonitorDownlinkedTelemetry) | [MissionOperationsSystem](#MissionOperationsSystem) |
| [TransmitAndReceiveSpacecraftSignals](#TransmitAndReceiveSpacecraftSignals) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [TrackAndRelayGroundSignals](#TrackAndRelayGroundSignals) | [DataTransmissionNetwork](#DataTransmissionNetwork) |
| [ManageCrewSchedules](#ManageCrewSchedules) | [Crew](#Crew) |
| [ProvideLunarOrbitInsertionThrust](#ProvideLunarOrbitInsertionThrust) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [CircularizeLunarOrbit](#CircularizeLunarOrbit) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [ControlLunarOrbitInsertionBurn](#ControlLunarOrbitInsertionBurn) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [ControlCabinEnvironment](#ControlCabinEnvironment) | [EnvironmentalControlAndPowerSystem](#EnvironmentalControlAndPowerSystem) |
| [GenerateAndDistributeElectricalPower](#GenerateAndDistributeElectricalPower) | [EnvironmentalControlAndPowerSystem](#EnvironmentalControlAndPowerSystem) |
| [ControlThermalEnvironment](#ControlThermalEnvironment) | [EnvironmentalControlAndPowerSystem](#EnvironmentalControlAndPowerSystem) |
| [AlignInertialPlatform](#AlignInertialPlatform) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [PerformOrbitalSystemCheckouts](#PerformOrbitalSystemCheckouts) | [Crew](#Crew) |
| [PrepareLanderForSeparation](#PrepareLanderForSeparation) | [Crew](#Crew) |
| [SeparateLanderFromOrbiter](#SeparateLanderFromOrbiter) | [LunarModuleSystem](#LunarModuleSystem) |
| [ExecuteDescentOrbitInsertion](./04_apollo11_operations.md#ExecuteDescentOrbitInsertion) | [LunarModuleSystem](#LunarModuleSystem) |
| [ExecuteDescentBurn](#ExecuteDescentBurn) | [LunarModuleSystem](#LunarModuleSystem) |
| [AcquireLandingRadarData](#AcquireLandingRadarData) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [ProcessDescentNavigation](#ProcessDescentNavigation) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [DisplayDescentData](#DisplayDescentData) | [Crew](#Crew) |
| [MonitorDescent](#MonitorDescent) | [MissionOperationsSystem](#MissionOperationsSystem) |
| [SelectLandingSite](#SelectLandingSite) | [Crew](#Crew) |
| [TouchDownAndShutDownEngine](#TouchDownAndShutDownEngine) | [LunarModuleSystem](#LunarModuleSystem) |
| [ManuallyPilotLander](#ManuallyPilotLander) | [Crew](#Crew) |
| [PerformPostLandingCheck](#PerformPostLandingCheck) | [Crew](#Crew) |
| [PrepareForExtravehicularActivity](#PrepareForExtravehicularActivity) | [Crew](#Crew) |
| [ProvideIndividualLifeSupport](#ProvideIndividualLifeSupport) | [EVASystem](#EVASystem) |
| [ConductSurfaceExploration](#ConductSurfaceExploration) | [Crew](#Crew) |
| [GatherLunarSamples](#GatherLunarSamples) | [Crew](#Crew) |
| [DeploySurfaceExperiments](#DeploySurfaceExperiments) | [Crew](#Crew) |
| [ReturnScientificData](#ReturnScientificData) | [DataTransmissionNetwork](#DataTransmissionNetwork) |
| [CompleteExtravehicularActivity](#CompleteExtravehicularActivity) | [Crew](#Crew) |
| [ConductSurfaceRestPeriod](#ConductSurfaceRestPeriod) | [Crew](#Crew) |
| [ExecuteAscentBurn](#ExecuteAscentBurn) | [LunarModuleSystem](#LunarModuleSystem) |
| [CalculateRendezvousManeuvers](#CalculateRendezvousManeuvers) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [ExecuteRendezvousBurns](#ExecuteRendezvousBurns) | [LunarModuleSystem](#LunarModuleSystem) |
| [ConnectSpacecraft](#ConnectSpacecraft) | [Crew](#Crew) |
| [TransferCrewAndMaterials](#TransferCrewAndMaterials) | [Crew](#Crew) |
| [DiscardAscentStage](#DiscardAscentStage) | [LunarModuleSystem](#LunarModuleSystem) |
| [ExecuteTransearthBurn](#ExecuteTransearthBurn) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [PrepareVehicleForReentry](#PrepareVehicleForReentry) | [Crew](#Crew) |
| [SeparateReturnCapsule](#SeparateReturnCapsule) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [GuideAtmosphericEntry](#GuideAtmosphericEntry) | [GuidanceNavigationAndControlSystem](#GuidanceNavigationAndControlSystem) |
| [DeployDecelerators](#DeployDecelerators) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [PerformSplashdown](#PerformSplashdown) | [CommandServiceModuleSystem](#CommandServiceModuleSystem) |
| [RetrieveVehicleAndCrew](#RetrieveVehicleAndCrew) | [RecoveryOperationsSystem](#RecoveryOperationsSystem) |
| [ExecuteQuarantine](#ExecuteQuarantine) | [QuarantineOperationsSystem](#QuarantineOperationsSystem) |
| [SecureReturnedSamples](#SecureReturnedSamples) | [SampleCurationSystem](#SampleCurationSystem) |
| [JettisonLaunchEscapeTower](#JettisonLaunchEscapeTower) | [Crew](#Crew) |
| [InitiateAbort](#InitiateAbort) | [Crew](#Crew) |
| [DiagnoseAndRecoverFromAlarm](#DiagnoseAndRecoverFromAlarm) | [Crew](#Crew) |


## 4. Coverage Summary


| Metric | Count |
|--------|-------|
| Total named system functions | 89 |
| Functions allocated to a logical component | 72 |
