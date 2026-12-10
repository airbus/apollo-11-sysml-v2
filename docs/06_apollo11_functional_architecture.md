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

*Parameters:* in crew, out boardedCrew

Transfers the flight crew into the vehicle and secures them for launch.

**Refines Operation:** [TransferCrewToVehicle](./04_apollo11_operations.md#TransferCrewToVehicle)


### <a id="func_ExecuteTerminalCountdown"></a>ExecuteTerminalCountdown

*Parameters:* out goForLaunch

Executes the final automated and manual checks leading to launch.

**Refines Operation:** [PerformPreLaunchCountdown](./04_apollo11_operations.md#PerformPreLaunchCountdown)


### <a id="func_ProvideStage1Thrust"></a>ProvideStage1Thrust

*Parameters:* in launchReadyStatus, out stage1BurnoutStatus

Provides primary thrust from liftoff through the first two minutes and 42 seconds of flight.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_ProvideStage2Thrust"></a>ProvideStage2Thrust

*Parameters:* in stage1BurnoutStatus, out stage2BurnoutStatus

Provides thrust after first stage separation to propel the vehicle to the edge of space.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_ProvideOrbitInsertionThrust"></a>ProvideOrbitInsertionThrust

*Parameters:* in stage2BurnoutStatus, out orbitalStatus

Provides the final thrust needed to achieve a stable Earth orbit.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_SeparateSpentStage"></a>SeparateSpentStage

*Parameters:* in currentStatus, out remainingStatus

Separates a spent stage and the interstage from the rest of the launch vehicle after engine cutoff. The launch vehicle computer sends the separation command. The spent S-IC stage and the S-II stage leave the vehicle in this way.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_GuideAscentTrajectory"></a>GuideAscentTrajectory

*Parameters:* in ascentStatus, out guidedStatus

Autonomously executes the pre-programmed flight plan and controls engine gimbaling. The launch vehicle computer also commands the stage and interstage separation events. The crew jettisons the launch escape tower.

**Refines Operation:** [ExecuteLaunchSequence](./04_apollo11_operations.md#ExecuteLaunchSequence)


### <a id="func_ObserveAscentDataFromCockpit"></a>ObserveAscentDataFromCockpit

*Parameters:* in ascentStatus

Allows the crew to monitor spacecraft displays and provides manual inputs or abort commands if necessary.

**Refines Operation:** [MonitorAscentTrajectory](./04_apollo11_operations.md#MonitorAscentTrajectory)


### <a id="func_AnalyzeLaunchTelemetryFromGround"></a>AnalyzeLaunchTelemetryFromGround

*Parameters:* in ascentStatus

Receives and analyzes telemetry on the ground to provide go/no-go decisions to the crew.

**Refines Operation:** [MonitorAscentTrajectory](./04_apollo11_operations.md#MonitorAscentTrajectory)


### <a id="func_VerifyReadinessForTranslunarInjection"></a>VerifyReadinessForTranslunarInjection

*Parameters:* in currentStatus, out launchDecision

Checks the launch vehicle and the spacecraft while the vehicle coasts in Earth parking orbit. The crew and the ground controllers use the result to decide if the translunar injection burn can start.

**Refines Operation:** [CheckOutInEarthParkingOrbit](./04_apollo11_operations.md#CheckOutInEarthParkingOrbit)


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


### <a id="func_ExtractLanderFromLaunchVehicle"></a>ExtractLanderFromLaunchVehicle

*Parameters:* in currentStatus, out extractedStatus

Takes the Lunar Module out of its housing on the S-IVB stage after docking. Explosive devices release the Lunar Module. The thrusters of the Command and Service Module pull the docked vehicles away from the stage.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_DisposeOfUpperStage"></a>DisposeOfUpperStage

*Parameters:* in currentStatus, out disposedStatus

Moves the spent S-IVB stage away from the spacecraft. The stage dumps its residual propellant. Thrust from the auxiliary propulsion system and from propellant venting sends the stage on a path behind the Moon into solar orbit.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_ProvideAttitudeControlThrust"></a>ProvideAttitudeControlThrust

*Parameters:* in currentStatus, out newAttitudeStatus

Fires Reaction Control System thrusters to orient the spacecraft.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_MechanicallyLatchModules"></a>MechanicallyLatchModules

*Parameters:* in currentStatus, out dockedStatus

Engages the docking probe and latches to form a rigid connection between two modules.

**Refines Operation:** [PerformTranspositionDockingExtraction](./04_apollo11_operations.md#PerformTranspositionDockingExtraction)


### <a id="func_UpdateNavigationState"></a>UpdateNavigationState

*Parameters:* in currentStatus, out updatedStatus

Determines the position and the velocity of the spacecraft from onboard measurements and from tracking data of the ground network. The result is the basis for each course correction.

**Refines Operation:** [ConductMidCourseCorrections](./04_apollo11_operations.md#ConductMidCourseCorrections)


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

Fires the main engine to slow the spacecraft into an elliptical lunar orbit. The function CircularizeLunarOrbit covers the second, shorter burn that later makes the orbit circular.

**Refines Operation:** [ExecuteLOIBurn](./04_apollo11_operations.md#ExecuteLOIBurn)


### <a id="func_CircularizeLunarOrbit"></a>CircularizeLunarOrbit

*Parameters:* in currentStatus, out circularizedStatus

Fires the main engine in a second, shorter burn in lunar orbit. The burn changes the elliptical orbit into a nearly circular orbit.

**Refines Operation:** [ExecuteLunarOrbitCircularizationBurn](./04_apollo11_operations.md#ExecuteLunarOrbitCircularizationBurn)


### <a id="func_ControlLunarOrbitInsertionBurn"></a>ControlLunarOrbitInsertionBurn

*Parameters:* in currentStatus, out finalStatus

Guides the LOI burn to achieve the target orbit.

**Refines Operation:** [ExecuteLOIBurn](./04_apollo11_operations.md#ExecuteLOIBurn)


### <a id="func_ControlCabinEnvironment"></a>ControlCabinEnvironment

*Parameters:* in currentStatus

Keeps the cabin atmosphere fit for the crew. It controls the cabin pressure, supplies oxygen, and removes carbon dioxide and other metabolic by-products from the air. It also collects and stores the metabolic waste of the crew.

**Refines Operation:** [MonitorSpacecraftSystems](./04_apollo11_operations.md#MonitorSpacecraftSystems)


### <a id="func_GenerateAndDistributeElectricalPower"></a>GenerateAndDistributeElectricalPower

*Parameters:* in currentStatus

Generates electrical power on board and supplies it to the primary buses of the vehicle.

**Refines Operation:** [MonitorSpacecraftSystems](./04_apollo11_operations.md#MonitorSpacecraftSystems)


### <a id="func_ControlThermalEnvironment"></a>ControlThermalEnvironment

*Parameters:* in currentStatus

Removes the heat of the crew and of the equipment and keeps the cabin and the equipment inside the temperature range that they need.

**Refines Operation:** [MonitorSpacecraftSystems](./04_apollo11_operations.md#MonitorSpacecraftSystems)


### <a id="func_AlignInertialPlatform"></a>AlignInertialPlatform

*Parameters:* in currentStatus, out alignedStatus

Sets the inertial platform of the guidance system to a known reference direction. The crew uses star sightings. On the lunar surface the crew also uses the gravity field of the Moon.

**Refines Operation:** [ConductLunarOrbitCheckouts](./04_apollo11_operations.md#ConductLunarOrbitCheckouts)


### <a id="func_PerformOrbitalSystemCheckouts"></a>PerformOrbitalSystemCheckouts

*Parameters:* in currentStatus, out checkedVehicle

Performs system health checks while in lunar orbit.

**Refines Operation:** [ConductLunarOrbitCheckouts](./04_apollo11_operations.md#ConductLunarOrbitCheckouts)


### <a id="func_PrepareLanderForSeparation"></a>PrepareLanderForSeparation

*Parameters:* in currentStatus, out preppedVehicle

Lets the crew transfer from the Command Module to the Lunar Module. Activates and configures the Lunar Module for independent flight.

**Refines Operation:** [PrepareLMforUndocking](./04_apollo11_operations.md#PrepareLMforUndocking)


### <a id="func_SeparateLanderFromOrbiter"></a>SeparateLanderFromOrbiter

*Parameters:* in currentStatus, out lander, out orbiter

Physically separates the two spacecraft.

**Refines Operation:** [PerformLMUndocking](./04_apollo11_operations.md#PerformLMUndocking)


### <a id="func_ExecuteDescentOrbitInsertion"></a>ExecuteDescentOrbitInsertion

*Parameters:* in currentStatus, out insertedStatus

Fires the descent engine of the Lunar Module in a short burn. The burn moves the lander from the circular lunar orbit into the lower descent orbit.

**Refines Operation:** [ExecuteDescentOrbitInsertion](./04_apollo11_operations.md#ExecuteDescentOrbitInsertion)


### <a id="func_ExecuteDescentBurn"></a>ExecuteDescentBurn

*Parameters:* in currentStatus, out descentStatus

Manages the main engine burn for powered descent.

**Refines Operation:** [ExecutePoweredDescentBurn](./04_apollo11_operations.md#ExecutePoweredDescentBurn)


### <a id="func_AcquireLandingRadarData"></a>AcquireLandingRadarData

*Parameters:* in currentStatus, out radarData

Measures the altitude and the velocity of the lander relative to the lunar surface with the landing radar.

**Refines Operation:** [MonitorDescentTelemetry](./04_apollo11_operations.md#MonitorDescentTelemetry)


### <a id="func_ProcessDescentNavigation"></a>ProcessDescentNavigation

*Parameters:* in radarData, out navigationData

Combines the radar data with the inertial data of the lander. The result is the navigation information for the guidance system and for the crew.

**Refines Operation:** [MonitorDescentTelemetry](./04_apollo11_operations.md#MonitorDescentTelemetry)


### <a id="func_DisplayDescentData"></a>DisplayDescentData

*Parameters:* in navigationData

Shows altitude and velocity data to the crew on the cockpit displays during the landing.

**Refines Operation:** [MonitorDescentTelemetry](./04_apollo11_operations.md#MonitorDescentTelemetry)


### <a id="func_MonitorDescent"></a>MonitorDescent

*Parameters:* in currentStatus, out monitoredStatus

Lets the ground controllers track the altitude and velocity telemetry of the lander during the landing.

**Refines Operation:** [MonitorDescentTelemetry](./04_apollo11_operations.md#MonitorDescentTelemetry)


### <a id="func_SelectLandingSite"></a>SelectLandingSite

*Parameters:* in currentStatus, out manualControl

Lets the crew assess the landing site by eye at the point called low gate. The crew then decides to keep the automatic control or to take manual control for the landing.

**Refines Operation:** [PerformManualPiloting](./04_apollo11_operations.md#PerformManualPiloting)


### <a id="func_TouchDownAndShutDownEngine"></a>TouchDownAndShutDownEngine

*Parameters:* in currentStatus, out vehicleOnSurface

Detects the contact of the landing probes with the lunar surface and stops the descent engine. The landing gear then takes the touchdown loads.

**Refines Operation:** [ExecutePoweredDescentBurn](./04_apollo11_operations.md#ExecutePoweredDescentBurn)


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


### <a id="func_ProvideIndividualLifeSupport"></a>ProvideIndividualLifeSupport

Provides life support for a crew member on the lunar surface outside the lander.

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

*Parameters:* out deployedInstruments

Sets up scientific instrument packages on the lunar surface. The function ReturnScientificData covers the data that the deployed instruments supply later.

**Refines Operation:** [DeployScientificInstruments](./04_apollo11_operations.md#DeployScientificInstruments)


### <a id="func_ReturnScientificData"></a>ReturnScientificData

*Parameters:* in deployedInstruments, out scienceData

Sends the data of the deployed instruments to Earth. The ground network receives the data and relays it to the science teams.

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

*Parameters:* in crew, out securedCrew

Implements biological isolation protocols for the crew.

**Refines Operation:** [InitiateQuarantineProcedures](./04_apollo11_operations.md#InitiateQuarantineProcedures)


### <a id="func_SecureReturnedSamples"></a>SecureReturnedSamples

*Parameters:* in samples, out finalSamples

Secures the collected lunar materials for scientific study.

**Refines Operation:** [SecureLunarSamples](./04_apollo11_operations.md#SecureLunarSamples)


### <a id="func_JettisonLaunchEscapeTower"></a>JettisonLaunchEscapeTower

*Parameters:* in currentStatus, out jettisonedStatus

Discards the unused launch escape tower from the spacecraft during ascent.

**Refines Operation:** [JettisonLaunchEscapeSystem](./04_apollo11_operations.md#JettisonLaunchEscapeSystem)


### <a id="func_InitiateAbort"></a>InitiateAbort

*Parameters:* in ascentStatus, out abortedStatus

Starts a launch abort on a command from the crew or from the automatic detection system during ascent.

**Refines Operation:** [ManageAbortModes](./04_apollo11_operations.md#ManageAbortModes)


### <a id="func_DiagnoseAndRecoverFromAlarm"></a>DiagnoseAndRecoverFromAlarm

*Parameters:* in currentStatus, out recoveredStatus

Finds the cause of a computer alarm and restores normal operation so that the landing can continue.

**Refines Operation:** [RespondToProgramAlarms](./04_apollo11_operations.md#RespondToProgramAlarms)


### <a id="func_PerformLunarMission"></a>PerformLunarMission

![PerformLunarMission](../diagrams/PerformLunarMissionView.svg)

*Parameters:* in plan, in vehicleSystem, in flightCrew, out finalReport

The top-level function to transport a human crew to the lunar surface, enable exploration, and return them safely to Earth.

**Refines Operation:** [Apollo11Mission](#Apollo11Mission)


### <a id="func_ExecuteOutboundJourney"></a>ExecuteOutboundJourney

![ExecuteOutboundJourney](../diagrams/ExecuteOutboundJourneyView.svg)

*Parameters:* in assembledSystem, in crew, out vehicleInLunarOrbit, out crewInLunarOrbit

To execute all operations required to travel from a pre-launch state on Earth to achieving a stable orbit around the Moon.


### <a id="func_ConductLunarOperations"></a>ConductLunarOperations

![ConductLunarOperations](../diagrams/ConductLunarOperationsView.svg)

*Parameters:* in vehicleInLunarOrbit, in crew, out returnReadyVehicle, out returnReadyCrew, out samples, out science

To perform all operations in the lunar environment, including landing, exploration, and returning to the main vehicle in lunar orbit.


### <a id="func_ExecuteReturnJourney"></a>ExecuteReturnJourney

![ExecuteReturnJourney](../diagrams/ExecuteReturnJourneyView.svg)

*Parameters:* in returnReadyVehicle, in crew, in samples, out recoveredCrew, out recoveredSamples

To execute all operations required to leave lunar orbit, travel back to Earth, and safely recover the crew and mission assets.


### <a id="func_PrepareForLaunch"></a>PrepareForLaunch

![PrepareForLaunch](../diagrams/PrepareForLaunchView.svg)

*Parameters:* in assembledVehicle, in crew, out launchReadyVehicle, out readyCrew

Covers final ground preparations. Corresponds to the PrepareForMissionPhase.

**Refines Operation:** [PrepareForMissionPhase](./04_apollo11_operations.md#PrepareForMissionPhase)


### <a id="func_LaunchToOrbit"></a>LaunchToOrbit

![LaunchToOrbit](../diagrams/LaunchToOrbitView.svg)

*Parameters:* in launchReadyVehicle, out vehicleInEarthOrbit

Applies motive force to overcome gravity and achieve a stable Earth orbit. Corresponds to the LaunchPhase.

**Refines Operation:** [LaunchPhase](./04_apollo11_operations.md#LaunchPhase)


### <a id="func_SetTranslunarCourse"></a>SetTranslunarCourse

![SetTranslunarCourse](../diagrams/SetTranslunarCourseView.svg)

*Parameters:* in vehicleInEarthOrbit, out vehicleOnTranslunarTrajectory

Checks the vehicle in Earth parking orbit, then executes a propulsive maneuver to leave Earth orbit and reconfigure the vehicle. The reconfiguration ends with the extraction of the Lunar Module and the disposal of the S-IVB stage. Corresponds to the TransLunarInjectionPhase.

**Refines Operation:** [TransLunarInjectionPhase](./04_apollo11_operations.md#TransLunarInjectionPhase)


### <a id="func_TraverseToMoon"></a>TraverseToMoon

![TraverseToMoon](../diagrams/TraverseToMoonView.svg)

*Parameters:* in vehicleOnTranslunarTrajectory, in crew, out vehicleInLunarSphere, out crewInLunarSphere

Navigates the vehicle across cislunar space. Corresponds to the TransLunarCoastPhase.

**Refines Operation:** [TransLunarCoastPhase](./04_apollo11_operations.md#TransLunarCoastPhase)


### <a id="func_AchieveLunarOrbit"></a>AchieveLunarOrbit

![AchieveLunarOrbit](../diagrams/AchieveLunarOrbitView.svg)

*Parameters:* in vehicleInLunarSphere, out vehicleInStableLunarOrbit

Executes a propulsive maneuver for gravitational capture by the Moon into an elliptical orbit. A second burn then changes the orbit into a nearly circular orbit. Corresponds to the LunarOrbitInsertionPhase.

**Refines Operation:** [LunarOrbitInsertionPhase](./04_apollo11_operations.md#LunarOrbitInsertionPhase)


### <a id="func_PrepareForLanding"></a>PrepareForLanding

![PrepareForLanding](../diagrams/PrepareForLandingView.svg)

*Parameters:* in combinedVehicle, out separatedLander, out separatedOrbiter

Prepares and separates the landing vehicle from the main vehicle, then lowers the orbit of the landing vehicle for the descent. Corresponds to the LunarOrbitOperationsDescentPreparationPhase.

**Refines Operation:** [LunarOrbitOperationsDescentPreparationPhase](./04_apollo11_operations.md#LunarOrbitOperationsDescentPreparationPhase)


### <a id="func_LandOnSurface"></a>LandOnSurface

![LandOnSurface](../diagrams/LandOnSurfaceView.svg)

*Parameters:* in landingVehicle, out vehicleOnSurface

Executes a controlled, powered descent from lunar orbit to the surface. Corresponds to the PoweredDescentPhase.

**Refines Operation:** [PoweredDescentPhase](./04_apollo11_operations.md#PoweredDescentPhase)


### <a id="func_ExploreLunarSurface"></a>ExploreLunarSurface

![ExploreLunarSurface](../diagrams/ExploreLunarSurfaceView.svg)

*Parameters:* in vehicleOnSurface, out collectedSamples, out deployedScience

Conducts all planned extravehicular activities on the Moon. Corresponds to the LunarSurfaceOperationsPhase.

**Refines Operation:** [LunarSurfaceOperationsPhase](./04_apollo11_operations.md#LunarSurfaceOperationsPhase)


### <a id="func_ReturnToOrbitAndDock"></a>ReturnToOrbitAndDock

![ReturnToOrbitAndDock](../diagrams/ReturnToOrbitAndDockView.svg)

*Parameters:* in ascentVehicleOnSurface, in mainVehicleInOrbit, in samplesToTransfer, out mainVehicleWithCrew

Leaves the lunar surface, achieves orbit, and physically connects with the primary vehicle. Corresponds to the LunarAscentRendezvousPhase.

**Refines Operation:** [LunarAscentRendezvousPhase](./04_apollo11_operations.md#LunarAscentRendezvousPhase)


### <a id="func_SetTransearthCourse"></a>SetTransearthCourse

![SetTransearthCourse](../diagrams/SetTransearthCourseView.svg)

*Parameters:* in mainVehicleInLunarOrbit, out vehicleOnTransearthTrajectory

Executes a propulsive maneuver to leave lunar orbit and begin the journey to Earth. Corresponds to the TransEarthInjectionPhase.

**Refines Operation:** [TransEarthInjectionPhase](./04_apollo11_operations.md#TransEarthInjectionPhase)


### <a id="func_TraverseToEarth"></a>TraverseToEarth

![TraverseToEarth](../diagrams/TraverseToEarthView.svg)

*Parameters:* in vehicleOnTransearthTrajectory, out reentryReadyVehicle

Navigates the vehicle to Earth and prepares for reentry. Corresponds to the TransEarthCoastPhase.

**Refines Operation:** [TransEarthCoastPhase](./04_apollo11_operations.md#TransEarthCoastPhase)


### <a id="func_ReenterAndLand"></a>ReenterAndLand

![ReenterAndLand](../diagrams/ReenterAndLandView.svg)

*Parameters:* in reentryReadyVehicle, in crew, out landedVehicle, out landedCrew

Manages atmospheric entry and executes a safe landing. Corresponds to the ReentryLandingPhase.

**Refines Operation:** [ReentryLandingPhase](./04_apollo11_operations.md#ReentryLandingPhase)


### <a id="func_RecoverCrewAndAssets"></a>RecoverCrewAndAssets

![RecoverCrewAndAssets](../diagrams/RecoverCrewAndAssetsView.svg)

*Parameters:* in landedVehicle, in samplesOnboard, out securedCrew, out securedSamples

Retrieves the crew and vehicle and initiates post-mission protocols. Corresponds to the RecoveryQuarantinePhase.

**Refines Operation:** [RecoveryQuarantinePhase](./04_apollo11_operations.md#RecoveryQuarantinePhase)



## 3. Coverage Summary


| Metric | Count |
|--------|-------|
| Total mission operations | 45 |
| Operations with implementing functions documented | 45 |

