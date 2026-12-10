# Apollo 11 Mission: Operations Layer


## 1. Introduction

This document defines the mission context (external entities the Apollo 11 mission interacted with), the chronological mission phases, and the mission operations executed within each phase.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Mission Definition

Apollo 11 was the fifth human spaceflight of NASA's Apollo program and the first crewed lunar landing mission. It launched on 16 July 1969 and achieved lunar landing at Tranquility Base on 20 July 1969. Neil Armstrong and Buzz Aldrin spent approximately 21 hours on the lunar surface, collecting 21.5 kg of samples and deploying the Early Apollo Scientific Experiments Package. The Command Module splashed down on 24 July 1969, completing an 8-day mission.


## 3. Mission Context — External Entities

The Apollo 11 mission operated within the following external context:

* <a id="LaunchSite"></a>**LaunchSite:** The specific ground facility from which the mission originates.
* <a id="VehicleAssemblyBuilding"></a>**VehicleAssemblyBuilding:** The massive facility used to stack the space vehicle.
* <a id="LaunchControlCenter"></a>**LaunchControlCenter:** The facility for controlling the pre-launch and launch sequences.
* <a id="CrawlerTransporter"></a>**CrawlerTransporter:** The mobile platform used to move the rocket from the VAB to the launch pad.
* <a id="MissionControl"></a>**MissionControl:** The Earth-based command, control, and analysis center for post-launch operations.
* <a id="RecoveryForces"></a>**RecoveryForces:** The assets tasked with retrieving the crew and capsule after splashdown.
* <a id="MannedSpaceFlightNetwork"></a>**MannedSpaceFlightNetwork:** The Manned Space Flight Network (abbreviated MSFN, pronounced "misfin") was a set of tracking stations built to support the American Mercury, Gemini, Apollo, and Skylab space programs.
* <a id="MultistageRocket"></a>**MultistageRocket:** An abstract representation of a rocket composed of multiple stages.
* <a id="ApolloSpacecraft"></a>**ApolloSpacecraft:** The complete payload stack for the Apollo mission, including the CSM, LM, SLA, and Launch Escape System.
* <a id="ExtravehicularMobilityUnit"></a>**ExtravehicularMobilityUnit:** The 'A7L' spacesuit, a self-contained personal spacecraft providing life support for lunar EVAs.


## 4. Mission Crew

The Apollo 11 crew comprised Neil Armstrong (Commander), Michael Collins (Command Module Pilot), and Buzz Aldrin (Lunar Module Pilot). Full crew biographies are documented in [01_apollo11_program.md](./01_apollo11_program.md).


## 5. Mission Phases

The Apollo 11 mission was structured as a sequential state machine of 13 phases:

![Apollo 11 Mission State Machine](../diagrams/Apollo11MissionPhasesView.svg)

| # | Phase | Description | Key Operations |
|---|-------|-------------|----------------|
| 1 | <a id="PrepareForMissionPhase"></a>**PrepareForMissionPhase** | Covers final ground preparations. Corresponds to the PrepareForMissionPhase. | [LoadConsumablesAndPropellants](#LoadConsumablesAndPropellants), [TransferCrewToVehicle](#TransferCrewToVehicle) |
| 2 | <a id="LaunchPhase"></a>**LaunchPhase** | Applies motive force to overcome gravity and achieve a stable Earth orbit. Corresponds to the LaunchPhase. | [PerformPreLaunchCountdown](#PerformPreLaunchCountdown), [ExecuteLaunchSequence](#ExecuteLaunchSequence), [MonitorAscentTrajectory](#MonitorAscentTrajectory) |
| 3 | <a id="TransLunarInjectionPhase"></a>**TransLunarInjectionPhase** | Executes a propulsive maneuver to leave Earth orbit and reconfigure the vehicle. Corresponds to the TransLunarInjectionPhase. | [ExecuteTLIBurn](#ExecuteTLIBurn), [PerformTranspositionDockingExtraction](#PerformTranspositionDockingExtraction) |
| 4 | <a id="TransLunarCoastPhase"></a>**TransLunarCoastPhase** | Navigates the vehicle across cislunar space. Corresponds to the TransLunarCoastPhase. | [ConductMidCourseCorrections](#ConductMidCourseCorrections), [MonitorSpacecraftSystems](#MonitorSpacecraftSystems), [CommunicateWithMissionControl](#CommunicateWithMissionControl), [ManageCrewRestPeriods](#ManageCrewRestPeriods) |
| 5 | <a id="LunarOrbitInsertionPhase"></a>**LunarOrbitInsertionPhase** | Executes a propulsive maneuver for gravitational capture by the Moon. Corresponds to the LunarOrbitInsertionPhase. | [ExecuteLOIBurn](#ExecuteLOIBurn) |
| 6 | <a id="LunarOrbitOperationsDescentPreparationPhase"></a>**LunarOrbitOperationsDescentPreparationPhase** | Prepares and separates the landing vehicle from the main vehicle. Corresponds to the LunarOrbitOperationsDescentPreparationPhase. | [ConductLunarOrbitCheckouts](#ConductLunarOrbitCheckouts), [PrepareLMforUndocking](#PrepareLMforUndocking), [PerformLMUndocking](#PerformLMUndocking) |
| 7 | <a id="PoweredDescentPhase"></a>**PoweredDescentPhase** | Executes a controlled, powered descent from lunar orbit to the surface. Corresponds to the PoweredDescentPhase. | [ExecutePoweredDescentBurn](#ExecutePoweredDescentBurn), [MonitorDescentTelemetry](#MonitorDescentTelemetry), [PerformManualPiloting](#PerformManualPiloting) |
| 8 | <a id="LunarSurfaceOperationsPhase"></a>**LunarSurfaceOperationsPhase** | Conducts all planned extravehicular activities on the Moon. Corresponds to the LunarSurfaceOperationsPhase. | [ConductLMPostLandingChecks](#ConductLMPostLandingChecks), [PrepareForEVA](#PrepareForEVA), [PerformLunarEVA](#PerformLunarEVA), [CollectLunarSamples](#CollectLunarSamples), [DeployScientificInstruments](#DeployScientificInstruments), [ConcludeEVA](#ConcludeEVA), [ManageLunarSurfaceRestPeriod](#ManageLunarSurfaceRestPeriod) |
| 9 | <a id="LunarAscentRendezvousPhase"></a>**LunarAscentRendezvousPhase** | Leaves the lunar surface, achieves orbit, and physically connects with the primary vehicle. Corresponds to the LunarAscentRendezvousPhase. | [ExecuteLunarAscentBurn](#ExecuteLunarAscentBurn), [PerformRendezvousManeuvers](#PerformRendezvousManeuvers), [ConductLMCSMDocking](#ConductLMCSMDocking), [TransferCrewAndSamples](#TransferCrewAndSamples), [JettisonLM](#JettisonLM) |
| 10 | <a id="TransEarthInjectionPhase"></a>**TransEarthInjectionPhase** | Executes a propulsive maneuver to leave lunar orbit and begin the journey to Earth. Corresponds to the TransEarthInjectionPhase. | [ExecuteTEIBurn](#ExecuteTEIBurn) |
| 11 | <a id="TransEarthCoastPhase"></a>**TransEarthCoastPhase** | Navigates the vehicle to Earth and prepares for reentry. Corresponds to the TransEarthCoastPhase. | [MonitorSpacecraftSystems](#MonitorSpacecraftSystems), [CommunicateWithMissionControl](#CommunicateWithMissionControl), [PrepareCMforReentry](#PrepareCMforReentry) |
| 12 | <a id="ReentryLandingPhase"></a>**ReentryLandingPhase** | Manages atmospheric entry and executes a safe landing. Corresponds to the ReentryLandingPhase. | [SeparateModules](#SeparateModules), [GuideReentryTrajectory](#GuideReentryTrajectory), [DeployParachutes](#DeployParachutes), [ConductSplashdownOperations](#ConductSplashdownOperations) |
| 13 | <a id="RecoveryQuarantinePhase"></a>**RecoveryQuarantinePhase** | Retrieves the crew and vehicle and initiates post-mission protocols. Corresponds to the RecoveryQuarantinePhase. | [RetrieveCrewAndCM](#RetrieveCrewAndCM), [InitiateQuarantineProcedures](#InitiateQuarantineProcedures), [SecureLunarSamples](#SecureLunarSamples) |


## 6. Mission Operations

The following operations define the mission activities executed during the phases above. Each operation is allocated to a system function and contributes to satisfying one or more mission requirements.

| Operation | Description | Implemented by Functions |
|-----------|-------------|--------------------------|
| <a id="LoadConsumablesAndPropellants"></a>**LoadConsumablesAndPropellants** | The process of fueling the Saturn V rocket and loading all necessary consumables like oxygen and water into the spacecraft. | [PerformPropellantLoading](#PerformPropellantLoading) |
| <a id="TransferCrewToVehicle"></a>**TransferCrewToVehicle** | The operation where the flight crew moves from the crew quarters to the launch pad and ingresses the Command Module. | [PerformCrewIngress](#PerformCrewIngress) |
| <a id="PerformPreLaunchCountdown"></a>**PerformPreLaunchCountdown** | The synchronized sequence of checks and configurations performed in the final hours and minutes leading up to liftoff. | [ExecuteTerminalCountdown](#ExecuteTerminalCountdown) |
| <a id="ExecuteLaunchSequence"></a>**ExecuteLaunchSequence** | The automated and monitored sequence of engine ignitions, vehicle ascent, and staging events that propel the vehicle into orbit. | [ProvideStage1Thrust](#ProvideStage1Thrust), [ProvideStage2Thrust](#ProvideStage2Thrust), [ProvideOrbitInsertionThrust](#ProvideOrbitInsertionThrust) |
| <a id="MonitorAscentTrajectory"></a>**MonitorAscentTrajectory** | The continuous tracking of the vehicle's speed, altitude, and flight path during ascent to ensure it is following the correct trajectory. | [GuideAscentTrajectory](#GuideAscentTrajectory), [ObserveAscentDataFromCockpit](#ObserveAscentDataFromCockpit), [AnalyzeLaunchTelemetryFromGround](#AnalyzeLaunchTelemetryFromGround) |
| <a id="ExecuteTLIBurn"></a>**ExecuteTLIBurn** | The critical engine burn of the S-IVB third stage to propel the spacecraft out of Earth orbit and onto a trajectory to the Moon. | [ProvideTranslunarInjectionThrust](#ProvideTranslunarInjectionThrust), [ControlTranslunarInjectionBurn](#ControlTranslunarInjectionBurn) |
| <a id="PerformTranspositionDockingExtraction"></a>**PerformTranspositionDockingExtraction** | The complex maneuver where the CSM separates, turns around, docks with the LM, and extracts it from the S-IVB stage. | [ExecuteTranspositionManeuver](#ExecuteTranspositionManeuver), [ProvideAttitudeControlThrust](#ProvideAttitudeControlThrust), [MechanicallyLatchModules](#MechanicallyLatchModules) |
| <a id="ConductMidCourseCorrections"></a>**ConductMidCourseCorrections** | Small propulsive burns performed during the coast phases to refine the spacecraft's trajectory. | [CalculateCourseCorrection](#CalculateCourseCorrection), [ExecuteCourseCorrectionBurn](#ExecuteCourseCorrectionBurn) |
| <a id="MonitorSpacecraftSystems"></a>**MonitorSpacecraftSystems** | The continuous monitoring of all onboard systems by the crew and Mission Control to ensure vehicle health. | [MonitorOnboardSystems](#MonitorOnboardSystems), [MonitorDownlinkedTelemetry](#MonitorDownlinkedTelemetry) |
| <a id="CommunicateWithMissionControl"></a>**CommunicateWithMissionControl** | The two-way exchange of voice, telemetry, and command data between the spacecraft and ground stations. | [TransmitAndReceiveSpacecraftSignals](#TransmitAndReceiveSpacecraftSignals), [TrackAndRelayGroundSignals](#TrackAndRelayGroundSignals) |
| <a id="ManageCrewRestPeriods"></a>**ManageCrewRestPeriods** | The scheduling and management of sleep, meals, and downtime for the crew to ensure their health and performance. | [ManageCrewSchedules](#ManageCrewSchedules) |
| <a id="ExecuteLOIBurn"></a>**ExecuteLOIBurn** | The engine burn of the Service Module to slow the spacecraft, allowing it to be captured into a stable lunar orbit. | [ProvideLunarOrbitInsertionThrust](#ProvideLunarOrbitInsertionThrust), [ControlLunarOrbitInsertionBurn](#ControlLunarOrbitInsertionBurn) |
| <a id="ConductLunarOrbitCheckouts"></a>**ConductLunarOrbitCheckouts** | A series of system health checks performed on the CSM and LM while in lunar orbit. | [PerformOrbitalSystemCheckouts](#PerformOrbitalSystemCheckouts) |
| <a id="PrepareLMforUndocking"></a>**PrepareLMforUndocking** | The process of activating the Lunar Module's systems and configuring it for independent flight. | [PrepareLanderForSeparation](#PrepareLanderForSeparation) |
| <a id="PerformLMUndocking"></a>**PerformLMUndocking** | The physical separation of the Lunar Module from the Command Module in lunar orbit. | [SeparateLanderFromOrbiter](#SeparateLanderFromOrbiter) |
| <a id="ExecutePoweredDescentBurn"></a>**ExecutePoweredDescentBurn** | The continuous, throttleable engine burn of the LM Descent Stage to control the descent from orbit to the lunar surface. | [ExecuteDescentBurn](#ExecuteDescentBurn) |
| <a id="MonitorDescentTelemetry"></a>**MonitorDescentTelemetry** | The real-time tracking of the LM's altitude and velocity during the landing phase. | [MonitorDescent](#MonitorDescent) |
| <a id="PerformManualPiloting"></a>**PerformManualPiloting** | The manual control of the LM by the Commander during the final phase of landing to avoid hazards. | [ManuallyPilotLander](#ManuallyPilotLander) |
| <a id="ConductLMPostLandingChecks"></a>**ConductLMPostLandingChecks** | A series of procedures performed after landing to safe the LM's systems and verify its integrity. | [PerformPostLandingCheck](#PerformPostLandingCheck) |
| <a id="PrepareForEVA"></a>**PrepareForEVA** | The process of the crew donning their spacesuits and depressurizing the LM cabin for surface exploration. | [PrepareForExtravehicularActivity](#PrepareForExtravehicularActivity) |
| <a id="PerformLunarEVA"></a>**PerformLunarEVA** | The extravehicular activity where the crew operates on the lunar surface to explore and conduct experiments. | [ProvideIndividualLifesupport](#ProvideIndividualLifesupport), [ConductSurfaceExploration](#ConductSurfaceExploration) |
| <a id="CollectLunarSamples"></a>**CollectLunarSamples** | The task of gathering and storing rock and soil samples from the lunar surface. | [GatherLunarSamples](#GatherLunarSamples) |
| <a id="DeployScientificInstruments"></a>**DeployScientificInstruments** | The setup of the Early Apollo Scientific Experiments Package (EASEP) on the lunar surface. | [DeploySurfaceExperiments](#DeploySurfaceExperiments) |
| <a id="ConcludeEVA"></a>**ConcludeEVA** | The process of the crew re-entering the LM, stowing equipment, and closing the hatch. | [CompleteExtravehicularActivity](#CompleteExtravehicularActivity) |
| <a id="ManageLunarSurfaceRestPeriod"></a>**ManageLunarSurfaceRestPeriod** | The scheduled rest and sleep period for the crew while on the Moon. | [ConductSurfaceRestPeriod](#ConductSurfaceRestPeriod) |
| <a id="ExecuteLunarAscentBurn"></a>**ExecuteLunarAscentBurn** | The firing of the LM Ascent Stage engine to lift off from the lunar surface and return to orbit. | [ExecuteAscentBurn](#ExecuteAscentBurn) |
| <a id="PerformRendezvousManeuvers"></a>**PerformRendezvousManeuvers** | A series of precise orbital maneuvers performed by the LM to match the orbit of and approach the CSM. | [CalculateRendezvousManeuvers](#CalculateRendezvousManeuvers), [ExecuteRendezvousBurns](#ExecuteRendezvousBurns) |
| <a id="ConductLMCSMDocking"></a>**ConductLMCSMDocking** | The physical connection of the LM Ascent Stage with the orbiting CSM. | [ConnectSpacecraft](#ConnectSpacecraft) |
| <a id="TransferCrewAndSamples"></a>**TransferCrewAndSamples** | The movement of the crew and collected lunar samples from the LM back into the Command Module. | [TransferCrewAndMaterials](#TransferCrewAndMaterials) |
| <a id="JettisonLM"></a>**JettisonLM** | The final separation from the LM Ascent Stage, leaving it in lunar orbit. | [DiscardAscentStage](#DiscardAscentStage) |
| <a id="ExecuteTEIBurn"></a>**ExecuteTEIBurn** | The engine burn of the Service Module to propel the CSM out of lunar orbit and onto a trajectory back to Earth. | [ExecuteTransearthBurn](#ExecuteTransearthBurn) |
| <a id="PrepareCMforReentry"></a>**PrepareCMforReentry** | Final checks and configurations of the Command Module in preparation for atmospheric entry. | [PrepareVehicleForReentry](#PrepareVehicleForReentry) |
| <a id="SeparateModules"></a>**SeparateModules** | The pyrotechnic separation of the Command Module from the Service Module just before reentry. | [SeparateReturnCapsule](#SeparateReturnCapsule) |
| <a id="GuideReentryTrajectory"></a>**GuideReentryTrajectory** | The controlled, lifting flight of the Command Module through the atmosphere to manage heating and target the landing zone. | [GuideAtmosphericEntry](#GuideAtmosphericEntry) |
| <a id="DeployParachutes"></a>**DeployParachutes** | The sequential deployment of drogue and main parachutes to slow the Command Module for a safe splashdown. | [DeployDecelerators](#DeployDecelerators) |
| <a id="ConductSplashdownOperations"></a>**ConductSplashdownOperations** | The final water landing of the Command Module and the activation of its recovery systems. | [PerformSplashdown](#PerformSplashdown) |
| <a id="RetrieveCrewAndCM"></a>**RetrieveCrewAndCM** | The location and recovery of the crew and capsule from the ocean by naval forces. | [RetrieveVehicleAndCrew](#RetrieveVehicleAndCrew) |
| <a id="InitiateQuarantineProcedures"></a>**InitiateQuarantineProcedures** | The implementation of biological isolation protocols for the crew, capsule, and samples upon their return. | [ExecuteQuarantine](#ExecuteQuarantine) |
| <a id="SecureLunarSamples"></a>**SecureLunarSamples** | The process of packaging and transporting the returned lunar samples to the Lunar Receiving Laboratory. | [SecureReturnedSamples](#SecureReturnedSamples) |
