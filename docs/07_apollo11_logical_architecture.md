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
| <a id="Spacecraft"></a>**Spacecraft** | No description provided. |
| <a id="GroundSupportSystem"></a>**GroundSupportSystem** | This system is the Earth-based infrastructure and personnel that manage, control, and support the mission from start to finish. |
| <a id="EVASystem"></a>**EVASystem** | This system consists of the personal equipment required for an astronaut to live and work in the vacuum of space on the lunar surface. |
| <a id="Crew"></a>**Crew** | This system represents the human operators who pilot the spacecraft, conduct experiments, and make real-time decisions. |


## 3. Function-to-Logical-Component Allocation

Each system function is allocated to the logical component responsible for its execution.

| Function | Allocated to Component |
|----------|----------------------|
| [PerformPropellantLoading](#PerformPropellantLoading) | [GroundSupportSystem](#GroundSupportSystem) |
| [PerformCrewIngress](#PerformCrewIngress) | [GroundSupportSystem](#GroundSupportSystem) |
| [ExecuteTerminalCountdown](#ExecuteTerminalCountdown) | [GroundSupportSystem](#GroundSupportSystem) |
| [ProvideStage1Thrust](#ProvideStage1Thrust) | [LaunchSystem](#LaunchSystem) |
| [ProvideStage2Thrust](#ProvideStage2Thrust) | [LaunchSystem](#LaunchSystem) |
| [ProvideOrbitInsertionThrust](#ProvideOrbitInsertionThrust) | [LaunchSystem](#LaunchSystem) |
| [GuideAscentTrajectory](#GuideAscentTrajectory) | [LaunchSystem](#LaunchSystem) |
| [ObserveAscentDataFromCockpit](#ObserveAscentDataFromCockpit) | [Crew](#Crew) |
| [AnalyzeLaunchTelemetryFromGround](#AnalyzeLaunchTelemetryFromGround) | [GroundSupportSystem](#GroundSupportSystem) |
| [ProvideTranslunarInjectionThrust](#ProvideTranslunarInjectionThrust) | [LaunchSystem](#LaunchSystem) |
| [ControlTranslunarInjectionBurn](#ControlTranslunarInjectionBurn) | [LaunchSystem](#LaunchSystem) |
| [ExecuteTranspositionManeuver](#ExecuteTranspositionManeuver) | [Crew](#Crew) |
| [ProvideAttitudeControlThrust](#ProvideAttitudeControlThrust) | [Spacecraft](#Spacecraft) |
| [MechanicallyLatchModules](#MechanicallyLatchModules) | [Spacecraft](#Spacecraft) |
| [CalculateCourseCorrection](#CalculateCourseCorrection) | [Spacecraft](#Spacecraft) |
| [ExecuteCourseCorrectionBurn](#ExecuteCourseCorrectionBurn) | [Spacecraft](#Spacecraft) |
| [MonitorOnboardSystems](#MonitorOnboardSystems) | [Crew](#Crew) |
| [MonitorDownlinkedTelemetry](#MonitorDownlinkedTelemetry) | [GroundSupportSystem](#GroundSupportSystem) |
| [TransmitAndReceiveSpacecraftSignals](#TransmitAndReceiveSpacecraftSignals) | [Spacecraft](#Spacecraft) |
| [ManageCrewSchedules](#ManageCrewSchedules) | [Crew](#Crew) |
| [ProvideLunarOrbitInsertionThrust](#ProvideLunarOrbitInsertionThrust) | [Spacecraft](#Spacecraft) |
| [ControlLunarOrbitInsertionBurn](#ControlLunarOrbitInsertionBurn) | [Spacecraft](#Spacecraft) |
| [PerformOrbitalSystemCheckouts](#PerformOrbitalSystemCheckouts) | [Crew](#Crew) |
| [PrepareLanderForSeparation](#PrepareLanderForSeparation) | [Crew](#Crew) |
| [SeparateLanderFromOrbiter](#SeparateLanderFromOrbiter) | [Spacecraft](#Spacecraft) |
| [ExecuteDescentBurn](#ExecuteDescentBurn) | [Spacecraft](#Spacecraft) |
| [MonitorDescent](#MonitorDescent) | [GroundSupportSystem](#GroundSupportSystem) |
| [ManuallyPilotLander](#ManuallyPilotLander) | [Crew](#Crew) |
| [PerformPostLandingCheck](#PerformPostLandingCheck) | [Crew](#Crew) |
| [PrepareForExtravehicularActivity](#PrepareForExtravehicularActivity) | [Crew](#Crew) |
| [ProvideIndividualLifesupport](#ProvideIndividualLifesupport) | [EVASystem](#EVASystem) |
| [ConductSurfaceExploration](#ConductSurfaceExploration) | [Crew](#Crew) |
| [GatherLunarSamples](#GatherLunarSamples) | [Crew](#Crew) |
| [DeploySurfaceExperiments](#DeploySurfaceExperiments) | [Crew](#Crew) |
| [CompleteExtravehicularActivity](#CompleteExtravehicularActivity) | [Crew](#Crew) |
| [ConductSurfaceRestPeriod](#ConductSurfaceRestPeriod) | [Crew](#Crew) |
| [ExecuteAscentBurn](#ExecuteAscentBurn) | [Spacecraft](#Spacecraft) |
| [CalculateRendezvousManeuvers](#CalculateRendezvousManeuvers) | [Spacecraft](#Spacecraft) |
| [ExecuteRendezvousBurns](#ExecuteRendezvousBurns) | [Spacecraft](#Spacecraft) |
| [ConnectSpacecraft](#ConnectSpacecraft) | [Crew](#Crew) |
| [TransferCrewAndMaterials](#TransferCrewAndMaterials) | [Crew](#Crew) |
| [DiscardAscentStage](#DiscardAscentStage) | [Spacecraft](#Spacecraft) |
| [ExecuteTransearthBurn](#ExecuteTransearthBurn) | [Spacecraft](#Spacecraft) |
| [PrepareVehicleForReentry](#PrepareVehicleForReentry) | [Crew](#Crew) |
| [SeparateReturnCapsule](#SeparateReturnCapsule) | [Spacecraft](#Spacecraft) |
| [GuideAtmosphericEntry](#GuideAtmosphericEntry) | [Spacecraft](#Spacecraft) |
| [DeployDecelerators](#DeployDecelerators) | [Spacecraft](#Spacecraft) |
| [PerformSplashdown](#PerformSplashdown) | [Spacecraft](#Spacecraft) |
| [RetrieveVehicleAndCrew](#RetrieveVehicleAndCrew) | [GroundSupportSystem](#GroundSupportSystem) |
| [ExecuteQuarantine](#ExecuteQuarantine) | [GroundSupportSystem](#GroundSupportSystem) |
| [SecureReturnedSamples](#SecureReturnedSamples) | [GroundSupportSystem](#GroundSupportSystem) |


## 4. Coverage Summary


| Metric | Count |
|--------|-------|
| Total named system functions | 69 |
| Functions allocated to a logical component | 51 |
