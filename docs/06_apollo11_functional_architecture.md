# Apollo 11 Mission: Functional Architecture


## 1. Introduction

This document defines the functional decomposition of the Apollo 11 mission and the allocation of functions to logical components. Functions form the bridge between the mission's operational requirements and the logical system architecture.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Mission Function Tree

The mission function tree decomposes the top-level mission action `PerformLunarMission` into the full hierarchy of system functions.


### <a id="func_PerformPropellantLoading"></a>PerformPropellantLoading

*Parameters:* in currentStatus, out loadedStatus

Fills and conditions all necessary propellants and consumables for the mission.

**Refines Operation:** [LoadConsumablesAndPropellants](./04_apollo11_operations.md#LoadConsumablesAndPropellants)


### <a id="func_PerformCrewIngress"></a>PerformCrewIngress

*Parameters:* out isCrewAboard

Transfers the flight crew into the vehicle and secures them for launch.

**Refines Operation:** [TransferCrewToVehicle](./04_apollo11_operations.md#TransferCrewToVehicle)


### <a id="func_ExecuteTerminalCountdown"></a>ExecuteTerminalCountdown

*Parameters:* out goForLaunch

Executes the final automated and manual checks leading to launch.

**Refines Operation:** [PerformPreLaunchCountdown](./04_apollo11_operations.md#PerformPreLaunchCountdown)


### <a id="func_ProvideStage1Thrust"></a>ProvideStage1Thrust

*Parameters:* in launchReadyStatus, out stage1BurnoutStatus

Provides primary thrust from liftoff through the first two and a half minutes of flight.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_ProvideStage2Thrust"></a>ProvideStage2Thrust

*Parameters:* in stage1BurnoutStatus, out stage2BurnoutStatus

Provides thrust after first stage separation to propel the vehicle to the edge of space.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_ProvideOrbitInsertionThrust"></a>ProvideOrbitInsertionThrust

*Parameters:* in stage2BurnoutStatus, out orbitalStatus

Provides the final thrust needed to achieve a stable Earth orbit.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_GuideAscentTrajectory"></a>GuideAscentTrajectory

*Parameters:* in ascentStatus, out guidedStatus

Autonomously executes the pre-programmed flight plan, controlling engine gimbaling and staging events.

**Refines Operation:** [MonitorAscentTrajectory](./04_apollo11_operations.md#MonitorAscentTrajectory)


### <a id="func_ObserveAscentDataFromCockpit"></a>ObserveAscentDataFromCockpit

*Parameters:* in ascentStatus

Allows the crew to monitor spacecraft displays and provides manual inputs or abort commands if necessary.

**Refines Operation:** [MonitorAscentTrajectory](./04_apollo11_operations.md#MonitorAscentTrajectory)


### <a id="func_AnalyzeLaunchTelemetryFromGround"></a>AnalyzeLaunchTelemetryFromGround

*Parameters:* in ascentStatus

Receives and analyzes telemetry on the ground to provide go/no-go decisions to the crew.

**Refines Operation:** [MonitorAscentTrajectory](./04_apollo11_operations.md#MonitorAscentTrajectory)


### <a id="func_ProvideTranslunarInjectionThrust"></a>ProvideTranslunarInjectionThrust

*Parameters:* in currentStatus, out postBurnStatus

Re-ignites the engine to propel the spacecraft out of Earth orbit and toward the Moon.

**Refines Operation:** [ExecuteTLIBurn](./04_apollo11_operations.md#ExecuteTLIBurn)


### <a id="func_ControlTranslunarInjectionBurn"></a>ControlTranslunarInjectionBurn

*Parameters:* in currentStatus

Guides the TLI burn to ensure accuracy.

**Refines Operation:** [ExecuteTLIBurn](./04_apollo11_operations.md#ExecuteTLIBurn)


### <a id="func_ExecuteTranspositionManeuver"></a>ExecuteTranspositionManeuver

*Parameters:* in currentStatus, out maneuveringStatus

Pilots the Command/Service Module after separation from the S-IVB stage.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_ProvideAttitudeControlThrust"></a>ProvideAttitudeControlThrust

*Parameters:* in currentStatus, out newAttitudeStatus

Fires Reaction Control System thrusters to orient the spacecraft.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_MechanicallyLatchModules"></a>MechanicallyLatchModules

*Parameters:* in currentStatus, out dockedStatus

Engages the docking probe and latches to form a rigid connection between two modules.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_CalculateCourseCorrection"></a>CalculateCourseCorrection

*Parameters:* in currentStatus, out burnPlan

Processes navigational data to determine the required vector for a mid-course correction burn.

**Refines Operation:** [ConductMidCourseCorrections](./04_apollo11_operations.md#ConductMidCourseCorrections)


### <a id="func_ExecuteCourseCorrectionBurn"></a>ExecuteCourseCorrectionBurn

*Parameters:* in burnPlan, out correctedStatus

Fires the main engine or RCS thrusters to execute the planned trajectory adjustment.

**Refines Operation:** [ConductMidCourseCorrections](./04_apollo11_operations.md#ConductMidCourseCorrections)


### <a id="func_MonitorOnboardSystems"></a>MonitorOnboardSystems

*Parameters:* in currentStatus

Allows the crew to observe and manage spacecraft systems from inside the cabin.

**Refines Operation:** [MonitorSpacecraftSystems](./04_apollo11_operations.md#MonitorSpacecraftSystems)


### <a id="func_MonitorDownlinkedTelemetry"></a>MonitorDownlinkedTelemetry

*Parameters:* in currentStatus

Allows ground controllers to observe spacecraft systems via telemetry.

**Refines Operation:** [MonitorSpacecraftSystems](./04_apollo11_operations.md#MonitorSpacecraftSystems)


### <a id="func_TransmitAndReceiveSpacecraftSignals"></a>TransmitAndReceiveSpacecraftSignals

*Parameters:* in currentStatus

Manages the vehicle's antennas and radios to send and receive data.

**Refines Operation:** [CommunicateWithMissionControl](./04_apollo11_operations.md#CommunicateWithMissionControl)


### <a id="func_TrackAndRelayGroundSignals"></a>TrackAndRelayGroundSignals

Manages the global network of ground stations to maintain a continuous link with the spacecraft.

**Refines Operation:** [CommunicateWithMissionControl](./04_apollo11_operations.md#CommunicateWithMissionControl)


### <a id="func_ManageCrewSchedules"></a>ManageCrewSchedules

*Parameters:* in currentStatus, out restedStatus

Manages the schedule for crew work, sleep, and meals.

**Refines Operation:** [ManageCrewRestPeriods](./04_apollo11_operations.md#ManageCrewRestPeriods)


### <a id="func_ProvideLunarOrbitInsertionThrust"></a>ProvideLunarOrbitInsertionThrust

*Parameters:* in currentStatus, out postBurnStatus

Fires the main engine to slow the spacecraft for lunar capture.

**Refines Operation:** [ExecuteLOIBurn](./04_apollo11_operations.md#ExecuteLOIBurn)


### <a id="func_ControlLunarOrbitInsertionBurn"></a>ControlLunarOrbitInsertionBurn

*Parameters:* in currentStatus, out finalStatus

Guides the LOI burn to achieve the target orbit.

**Refines Operation:** [ExecuteLOIBurn](./04_apollo11_operations.md#ExecuteLOIBurn)


### <a id="func_PerformOrbitalSystemCheckouts"></a>PerformOrbitalSystemCheckouts

*Parameters:* in currentStatus, out checkedVehicle

Performs system health checks while in lunar orbit.

**Refines Operation:** [ConductLunarOrbitCheckouts](./04_apollo11_operations.md#ConductLunarOrbitCheckouts)


### <a id="func_PrepareLanderForSeparation"></a>PrepareLanderForSeparation

*Parameters:* in currentStatus, out preppedVehicle

Activates and configures the Lunar Module for independent flight.

**Refines Operation:** [PrepareLMforUndocking](./04_apollo11_operations.md#PrepareLMforUndocking)


### <a id="func_SeparateLanderFromOrbiter"></a>SeparateLanderFromOrbiter

*Parameters:* in currentStatus, out lander, out orbiter

Physically separates the two spacecraft.

**Refines Operation:** [PerformLMUndocking](./04_apollo11_operations.md#PerformLMUndocking)


### <a id="func_ExecuteDescentBurn"></a>ExecuteDescentBurn

*Parameters:* in currentStatus, out descentStatus

Manages the main engine burn for powered descent.

**Refines Operation:** [ExecutePoweredDescentBurn](./04_apollo11_operations.md#ExecutePoweredDescentBurn)


### <a id="func_MonitorDescent"></a>MonitorDescent

*Parameters:* in currentStatus, out monitoredStatus

Tracks altitude and velocity telemetry during landing.

**Refines Operation:** [MonitorDescentTelemetry](./04_apollo11_operations.md#MonitorDescentTelemetry)


### <a id="func_ManuallyPilotLander"></a>ManuallyPilotLander

*Parameters:* in currentStatus, out pilotedStatus

Allows for manual control of the lander to avoid hazards.

**Refines Operation:** [PerformManualPiloting](./04_apollo11_operations.md#PerformManualPiloting)


### <a id="func_PerformPostLandingCheck"></a>PerformPostLandingCheck

*Parameters:* in currentStatus

Verifies the state of the vehicle after landing on the Moon.

**Refines Operation:** [ConductLMPostLandingChecks](./04_apollo11_operations.md#ConductLMPostLandingChecks)


### <a id="func_PrepareForExtravehicularActivity"></a>PrepareForExtravehicularActivity

*Parameters:* in currentStatus

Prepares the cabin and suits for surface exploration.

**Refines Operation:** [PrepareForEVA](./04_apollo11_operations.md#PrepareForEVA)


### <a id="func_ProvideIndividualLifesupport"></a>ProvideIndividualLifesupport

Provide life support for crew member on the lunar surface outside the lander.

**Refines Operation:** [PerformLunarEVA](./04_apollo11_operations.md#PerformLunarEVA)


### <a id="func_ConductSurfaceExploration"></a>ConductSurfaceExploration

*Parameters:* in currentStatus

The act of the crew operating on the lunar surface.

**Refines Operation:** [PerformLunarEVA](./04_apollo11_operations.md#PerformLunarEVA)


### <a id="func_GatherLunarSamples"></a>GatherLunarSamples

*Parameters:* out samples

Collects and stores geological samples.

**Refines Operation:** [CollectLunarSamples](./04_apollo11_operations.md#CollectLunarSamples)


### <a id="func_DeploySurfaceExperiments"></a>DeploySurfaceExperiments

*Parameters:* out scienceData

Sets up scientific instrument packages on the lunar surface.

**Refines Operation:** [DeployScientificInstruments](./04_apollo11_operations.md#DeployScientificInstruments)


### <a id="func_CompleteExtravehicularActivity"></a>CompleteExtravehicularActivity

*Parameters:* in currentStatus

Concludes the surface exploration and has the crew re-enter the vehicle.

**Refines Operation:** [ConcludeEVA](./04_apollo11_operations.md#ConcludeEVA)


### <a id="func_ConductSurfaceRestPeriod"></a>ConductSurfaceRestPeriod

Manages the crew rest period while on the lunar surface.

**Refines Operation:** [ManageLunarSurfaceRestPeriod](./04_apollo11_operations.md#ManageLunarSurfaceRestPeriod)


### <a id="func_ExecuteAscentBurn"></a>ExecuteAscentBurn

*Parameters:* in currentStatus, out ascentVehicle

Fires the ascent engine to lift off from the Moon.

**Refines Operation:** [ExecuteLunarAscentBurn](./04_apollo11_operations.md#ExecuteLunarAscentBurn)


### <a id="func_CalculateRendezvousManeuvers"></a>CalculateRendezvousManeuvers

*Parameters:* in currentStatus, out rendezvousPlan

Processes tracking data to compute the required burns for rendezvous.

**Refines Operation:** [PerformRendezvousManeuvers](./04_apollo11_operations.md#PerformRendezvousManeuvers)


### <a id="func_ExecuteRendezvousBurns"></a>ExecuteRendezvousBurns

*Parameters:* in rendezvousPlan, out proximalVehicle

Fires RCS thrusters to execute the rendezvous plan and approach the target vehicle.

**Refines Operation:** [PerformRendezvousManeuvers](./04_apollo11_operations.md#PerformRendezvousManeuvers)


### <a id="func_ConnectSpacecraft"></a>ConnectSpacecraft

*Parameters:* in currentStatus, out dockedVehicle

Performs the physical docking of the two vehicles.

**Refines Operation:** [ConductLMCSMDocking](./04_apollo11_operations.md#ConductLMCSMDocking)


### <a id="func_TransferCrewAndMaterials"></a>TransferCrewAndMaterials

*Parameters:* in currentStatus, in samples, out postTransferVehicle

Moves the crew and collected samples from the ascent stage to the main vehicle.

**Refines Operation:** [TransferCrewAndSamples](./04_apollo11_operations.md#TransferCrewAndSamples)


### <a id="func_DiscardAscentStage"></a>DiscardAscentStage

*Parameters:* in currentStatus, out finalVehicle

Jettisons the Lunar Module ascent stage.

**Refines Operation:** [JettisonLM](./04_apollo11_operations.md#JettisonLM)


### <a id="func_ExecuteTransearthBurn"></a>ExecuteTransearthBurn

*Parameters:* in currentStatus, out finalStatus

Performs the major propulsive maneuver to leave lunar orbit for Earth.

**Refines Operation:** [ExecuteTEIBurn](./04_apollo11_operations.md#ExecuteTEIBurn)


### <a id="func_PrepareVehicleForReentry"></a>PrepareVehicleForReentry

*Parameters:* in currentStatus, out finalStatus

Configures the main vehicle for atmospheric entry.

**Refines Operation:** [PrepareCMforReentry](./04_apollo11_operations.md#PrepareCMforReentry)


### <a id="func_SeparateReturnCapsule"></a>SeparateReturnCapsule

*Parameters:* in currentStatus, out capsule

Jettisons the service module before entering the atmosphere.

**Refines Operation:** [SeparateModules](./04_apollo11_operations.md#SeparateModules)


### <a id="func_GuideAtmosphericEntry"></a>GuideAtmosphericEntry

*Parameters:* in currentStatus, out reentryStatus

Controls the vehicle's trajectory through the atmosphere to manage heat and aim for the landing zone.

**Refines Operation:** [GuideReentryTrajectory](./04_apollo11_operations.md#GuideReentryTrajectory)


### <a id="func_DeployDecelerators"></a>DeployDecelerators

*Parameters:* in currentStatus, out descentStatus

Deploys the parachute system to slow the vehicle for landing.

**Refines Operation:** [DeployParachutes](./04_apollo11_operations.md#DeployParachutes)


### <a id="func_PerformSplashdown"></a>PerformSplashdown

*Parameters:* in currentStatus, out finalStatus

Manages the final water landing.

**Refines Operation:** [ConductSplashdownOperations](./04_apollo11_operations.md#ConductSplashdownOperations)


### <a id="func_RetrieveVehicleAndCrew"></a>RetrieveVehicleAndCrew

*Parameters:* in currentStatus, out recoveredCrew, out recoveredVehicle

Locates and recovers the crew and capsule from the ocean.

**Refines Operation:** [RetrieveCrewAndCM](./04_apollo11_operations.md#RetrieveCrewAndCM)


### <a id="func_ExecuteQuarantine"></a>ExecuteQuarantine

*Parameters:* in crew

Implements biological isolation protocols for the crew.

**Refines Operation:** [InitiateQuarantineProcedures](./04_apollo11_operations.md#InitiateQuarantineProcedures)


### <a id="func_SecureReturnedSamples"></a>SecureReturnedSamples

*Parameters:* in samples, out finalSamples

Secures the collected lunar materials for scientific study.

**Refines Operation:** [SecureLunarSamples](./04_apollo11_operations.md#SecureLunarSamples)


### <a id="func_PerformLunarMission"></a>PerformLunarMission

![PerformLunarMission](../diagrams/PerformLunarMissionView.svg)

*Parameters:* in plan, in vehicleSystem, in flightCrew, out finalReport

The top-level function to transport a human crew to the lunar surface, enable exploration, and return them safely to Earth.


### <a id="func_ExecuteOutboundJourney"></a>ExecuteOutboundJourney

![ExecuteOutboundJourney](../diagrams/ExecuteOutboundJourneyView.svg)

*Parameters:* in launchReadySystem, in crew, out vehicleInLunarOrbit

To execute all operations required to travel from a pre-launch state on Earth to achieving a stable orbit around the Moon.


### <a id="func_ConductLunarOperations"></a>ConductLunarOperations

![ConductLunarOperations](../diagrams/ConductLunarOperationsView.svg)

*Parameters:* in vehicleInLunarOrbit, out returnReadyVehicle, out samples, out science

To perform all operations in the lunar environment, including landing, exploration, and returning to the main vehicle in lunar orbit.


### <a id="func_ExecuteReturnJourney"></a>ExecuteReturnJourney

![ExecuteReturnJourney](../diagrams/ExecuteReturnJourneyView.svg)

*Parameters:* in returnReadyVehicle, in samples, out recoveredCrew, out recoveredSamples

To execute all operations required to leave lunar orbit, travel back to Earth, and safely recover the crew and mission assets.


### <a id="func_PrepareForLaunch"></a>PrepareForLaunch

![PrepareForLaunch](../diagrams/PrepareForLaunchView.svg)

*Parameters:* in assembledVehicle, in crew, out launchReadyVehicle, out readyCrew

Covers final ground preparations. Corresponds to the PrepareForMissionPhase.


### <a id="func_LaunchToOrbit"></a>LaunchToOrbit

![LaunchToOrbit](../diagrams/LaunchToOrbitView.svg)

*Parameters:* in launchReadyVehicle, out vehicleInEarthOrbit

Applies motive force to overcome gravity and achieve a stable Earth orbit. Corresponds to the LaunchPhase.


### <a id="func_SetTranslunarCourse"></a>SetTranslunarCourse

![SetTranslunarCourse](../diagrams/SetTranslunarCourseView.svg)

*Parameters:* in vehicleInEarthOrbit, out vehicleOnTranslunarTrajectory

Executes a propulsive maneuver to leave Earth orbit and reconfigure the vehicle. Corresponds to the TransLunarInjectionPhase.


### <a id="func_TraverseToMoon"></a>TraverseToMoon

![TraverseToMoon](../diagrams/TraverseToMoonView.svg)

*Parameters:* in vehicleOnTranslunarTrajectory, out vehicleInLunarSphere

Navigates the vehicle across cislunar space. Corresponds to the TransLunarCoastPhase.


### <a id="func_AchieveLunarOrbit"></a>AchieveLunarOrbit

![AchieveLunarOrbit](../diagrams/AchieveLunarOrbitView.svg)

*Parameters:* in vehicleInLunarSphere, out vehicleInStableLunarOrbit

Executes a propulsive maneuver for gravitational capture by the Moon. Corresponds to the LunarOrbitInsertionPhase.


### <a id="func_PrepareForLanding"></a>PrepareForLanding

![PrepareForLanding](../diagrams/PrepareForLandingView.svg)

*Parameters:* in combinedVehicle, out separatedLander, out separatedOrbiter

Prepares and separates the landing vehicle from the main vehicle. Corresponds to the LunarOrbitOperationsDescentPreparationPhase.


### <a id="func_LandOnSurface"></a>LandOnSurface

![LandOnSurface](../diagrams/LandOnSurfaceView.svg)

*Parameters:* in landingVehicle, out vehicleOnSurface

Executes a controlled, powered descent from lunar orbit to the surface. Corresponds to the PoweredDescentPhase.


### <a id="func_ExploreLunarSurface"></a>ExploreLunarSurface

![ExploreLunarSurface](../diagrams/ExploreLunarSurfaceView.svg)

*Parameters:* in vehicleOnSurface, out collectedSamples, out deployedScience

Conducts all planned extravehicular activities on the Moon. Corresponds to the LunarSurfaceOperationsPhase.


### <a id="func_ReturnToOrbitAndDock"></a>ReturnToOrbitAndDock

![ReturnToOrbitAndDock](../diagrams/ReturnToOrbitAndDockView.svg)

*Parameters:* in ascentVehicleOnSurface, in mainVehicleInOrbit, in samplesToTransfer, out mainVehicleWithCrew

Leaves the lunar surface, achieves orbit, and physically connects with the primary vehicle. Corresponds to the LunarAscentRendezvousPhase.


### <a id="func_SetTransearthCourse"></a>SetTransearthCourse

![SetTransearthCourse](../diagrams/SetTransearthCourseView.svg)

*Parameters:* in mainVehicleInLunarOrbit, out vehicleOnTransearthTrajectory

Executes a propulsive maneuver to leave lunar orbit and begin the journey to Earth. Corresponds to the TransEarthInjectionPhase.


### <a id="func_TraverseToEarth"></a>TraverseToEarth

![TraverseToEarth](../diagrams/TraverseToEarthView.svg)

*Parameters:* in vehicleOnTransearthTrajectory, out reentryReadyVehicle

Navigates the vehicle to Earth and prepares for reentry. Corresponds to the TransEarthCoastPhase.


### <a id="func_ReenterAndLand"></a>ReenterAndLand

![ReenterAndLand](../diagrams/ReenterAndLandView.svg)

*Parameters:* in reentryReadyVehicle, out landedVehicle

Manages atmospheric entry and executes a safe landing. Corresponds to the ReentryLandingPhase.


### <a id="func_RecoverCrewAndAssets"></a>RecoverCrewAndAssets

![RecoverCrewAndAssets](../diagrams/RecoverCrewAndAssetsView.svg)

*Parameters:* in landedVehicle, in samplesOnboard, out securedCrew, out securedSamples

Retrieves the crew and vehicle and initiates post-mission protocols. Corresponds to the RecoveryQuarantinePhase.



## 3. Coverage Summary


| Metric | Count |
|--------|-------|
| Total mission operations | 39 |
| Operations with implementing functions documented | 39 |

