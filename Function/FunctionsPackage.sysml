//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package FunctionsPackage {
	
	private import MissionPhasesPackage::*;
	private import ScalarValues::*;
	private import ModelingMetadata::*;
	private import CoSMAPackage::*;
	private import Views::*;

	item def VehicleStatus { doc /* Represents the complete state of a vehicle system, including configuration, resources, and trajectory. */ }
	item def CrewStatus { doc /* Represents the state of the crew, including health and readiness. */ }
	item def MissionPlan { doc /* Contains the overall objectives and parameters for the mission. */ }
	item def LunarSamples { doc /* Represents the collected geological materials from the Moon. */ }
	item def ScientificInstrument { doc /* Represents a scientific instrument package that the crew sets up on the lunar surface, for example the passive seismic experiment package or the laser ranging retroreflector. */ }
	item def ScientificData { doc /* Represents data gathered from deployed scientific instruments. */ }
	item def MissionReport { doc /* A comprehensive report detailing the outcomes of the mission. */ }
	item def LaunchDecision { doc /* The go or no-go decision for the translunar injection burn. */ }

	
	action def PerformPropellantLoading :> Function {
		in currentStatus: VehicleStatus;
		out loadedStatus: VehicleStatus;
		doc /* Fills and conditions all necessary propellants and consumables for the mission. */
		#refinement dependency PerformPropellantLoading to OperationsPackage::LoadConsumablesAndPropellants;
	}
	
	action def PerformCrewIngress :> Function {
		in crew: CrewStatus;
		out boardedCrew: CrewStatus;
		doc /* Transfers the flight crew into the vehicle and secures them for launch. */
		#refinement dependency PerformCrewIngress to OperationsPackage::TransferCrewToVehicle;
	}
	
	action def ExecuteTerminalCountdown :> Function {
		out goForLaunch: Boolean;
		doc /* Executes the final automated and manual checks leading to launch. */
		#refinement dependency ExecuteTerminalCountdown to OperationsPackage::PerformPreLaunchCountdown;
	}
	action def ProvideStage1Thrust :> Function {
		in launchReadyStatus: VehicleStatus;
		out stage1BurnoutStatus: VehicleStatus;
		doc /* Provides primary thrust from liftoff through the first two minutes and 42 seconds of flight. */
		#refinement dependency ProvideStage1Thrust to OperationsPackage::ExecuteLaunchSequence;
	}
	action def ProvideStage2Thrust :> Function {
		in stage1BurnoutStatus: VehicleStatus;
		out stage2BurnoutStatus: VehicleStatus;
		doc /* Provides thrust after first stage separation to propel the vehicle to the edge of space. */
		#refinement dependency ProvideStage2Thrust to OperationsPackage::ExecuteLaunchSequence;
	}
	action def ProvideOrbitInsertionThrust :> Function {
		in stage2BurnoutStatus: VehicleStatus;
		out orbitalStatus: VehicleStatus;
		doc /* Provides the final thrust needed to achieve a stable Earth orbit. */
		#refinement dependency ProvideOrbitInsertionThrust to OperationsPackage::ExecuteLaunchSequence;
	}
	action def SeparateSpentStage :> Function {
		in currentStatus: VehicleStatus;
		out remainingStatus: VehicleStatus;
		doc /* Separates a spent stage and the interstage from the rest of the launch vehicle after engine cutoff. The launch vehicle computer sends the separation command. The spent S-IC stage and the S-II stage leave the vehicle in this way. */
		#refinement dependency SeparateSpentStage to OperationsPackage::ExecuteLaunchSequence;
	}
	action def GuideAscentTrajectory :> Function {
		in ascentStatus: VehicleStatus;
		out guidedStatus: VehicleStatus;
		doc /* Autonomously executes the pre-programmed flight plan and controls engine gimbaling. The launch vehicle computer also commands the stage and interstage separation events. The crew jettisons the launch escape tower. */
		#refinement dependency GuideAscentTrajectory to OperationsPackage::ExecuteLaunchSequence;
	}
	action def ObserveAscentDataFromCockpit :> Function {
		in ascentStatus: VehicleStatus;
		doc /* Allows the crew to monitor spacecraft displays and provides manual inputs or abort commands if necessary. */
		#refinement dependency ObserveAscentDataFromCockpit to OperationsPackage::MonitorAscentTrajectory;
	}
	action def AnalyzeLaunchTelemetryFromGround :> Function {
		in ascentStatus: VehicleStatus;
		doc /* Receives and analyzes telemetry on the ground to provide go/no-go decisions to the crew. */
		#refinement dependency AnalyzeLaunchTelemetryFromGround to OperationsPackage::MonitorAscentTrajectory;
	}
	
	action def VerifyReadinessForTranslunarInjection :> Function {
		in currentStatus: VehicleStatus;
		out launchDecision: LaunchDecision;
		doc /* Checks the launch vehicle and the spacecraft while the vehicle coasts in Earth parking orbit. The crew and the ground controllers use the result to decide if the translunar injection burn can start. */
		#refinement dependency VerifyReadinessForTranslunarInjection to OperationsPackage::CheckOutInEarthParkingOrbit;
	}
	action def ProvideTranslunarInjectionThrust :> Function {
		in currentStatus: VehicleStatus;
		out postBurnStatus: VehicleStatus;
		doc /* Re-ignites the engine to propel the spacecraft out of Earth orbit and toward the Moon. */
		#refinement dependency ProvideTranslunarInjectionThrust to OperationsPackage::ExecuteTLIBurn;
	}
	action def ControlTranslunarInjectionBurn :> Function {
		in currentStatus: VehicleStatus;
		doc /* Guides the TLI burn to ensure accuracy. */
		#refinement dependency ControlTranslunarInjectionBurn to OperationsPackage::ExecuteTLIBurn;
	}
	action def ExecuteTranspositionManeuver :> Function {
		in currentStatus: VehicleStatus;
		out maneuveringStatus: VehicleStatus;
		doc /* Pilots the Command/Service Module after separation from the S-IVB stage. */
		#refinement dependency ExecuteTranspositionManeuver to OperationsPackage::PerformTranspositionDockingExtraction;
	}
	action def ExtractLanderFromLaunchVehicle :> Function {
		in currentStatus: VehicleStatus;
		out extractedStatus: VehicleStatus;
		doc /* Takes the Lunar Module out of its housing on the S-IVB stage after docking. Explosive devices release the Lunar Module. The thrusters of the Command and Service Module pull the docked vehicles away from the stage. */
		#refinement dependency ExtractLanderFromLaunchVehicle to OperationsPackage::PerformTranspositionDockingExtraction;
	}
	action def DisposeOfUpperStage :> Function {
		in currentStatus: VehicleStatus;
		out disposedStatus: VehicleStatus;
		doc /* Moves the spent S-IVB stage away from the spacecraft. The stage dumps its residual propellant. Thrust from the auxiliary propulsion system and from propellant venting sends the stage on a path behind the Moon into solar orbit. */
		#refinement dependency DisposeOfUpperStage to OperationsPackage::PerformTranspositionDockingExtraction;
	}
	action def ProvideAttitudeControlThrust :> Function {
		in currentStatus: VehicleStatus;
		out newAttitudeStatus: VehicleStatus;
		doc /* Fires Reaction Control System thrusters to orient the spacecraft. */
		#refinement dependency ProvideAttitudeControlThrust to OperationsPackage::PerformTranspositionDockingExtraction;
	}
	action def MechanicallyLatchModules :> Function {
		in currentStatus: VehicleStatus;
		out dockedStatus: VehicleStatus;
		doc /* Engages the docking probe and latches to form a rigid connection between two modules. */
		#refinement dependency MechanicallyLatchModules to OperationsPackage::PerformTranspositionDockingExtraction;
	}
	action def UpdateNavigationState :> Function {
		in currentStatus: VehicleStatus;
		out updatedStatus: VehicleStatus;
		doc /* Determines the position and the velocity of the spacecraft from onboard measurements and from tracking data of the ground network. The result is the basis for each course correction. */
		#refinement dependency UpdateNavigationState to OperationsPackage::ConductMidCourseCorrections;
	}
	action def CalculateCourseCorrection :> Function {
		in currentStatus: VehicleStatus;
		out burnPlan: VehicleStatus {
			doc /* Using VehicleStatus to represent the plan. */
		}
		doc /* Processes navigational data to determine the required vector for a mid-course correction burn. */
		#refinement dependency CalculateCourseCorrection to OperationsPackage::ConductMidCourseCorrections;
	}
	action def ExecuteCourseCorrectionBurn :> Function {
		in burnPlan: VehicleStatus;
		out correctedStatus: VehicleStatus;
		doc /* Fires the main engine or RCS thrusters to execute the planned trajectory adjustment. */
		#refinement dependency ExecuteCourseCorrectionBurn to OperationsPackage::ConductMidCourseCorrections;
	}
	
	action def MonitorOnboardSystems :> Function {
		in currentStatus: VehicleStatus;
		doc /* Allows the crew to observe and manage spacecraft systems from inside the cabin. */
		#refinement dependency MonitorOnboardSystems to OperationsPackage::MonitorSpacecraftSystems;
	}
	action def MonitorDownlinkedTelemetry :> Function {
		in currentStatus: VehicleStatus;
		doc /* Allows ground controllers to observe spacecraft systems via telemetry. */
		#refinement dependency MonitorDownlinkedTelemetry to OperationsPackage::MonitorSpacecraftSystems;
	}
	action def TransmitAndReceiveSpacecraftSignals :> Function {
		in currentStatus: VehicleStatus;
		doc /* Manages the vehicle's antennas and radios to send and receive data. */
		#refinement dependency TransmitAndReceiveSpacecraftSignals to OperationsPackage::CommunicateWithMissionControl;
	}
	
	action def TrackAndRelayGroundSignals :> Function {
		doc /* Manages the global network of ground stations to maintain a continuous link with the spacecraft. */
		#refinement dependency TrackAndRelayGroundSignals to OperationsPackage::CommunicateWithMissionControl;
	}
	action def ManageCrewSchedules :> Function {
		in currentStatus: CrewStatus;
		out restedStatus: CrewStatus;
		doc /* Manages the schedule for crew work, sleep, and meals. */
		#refinement dependency ManageCrewSchedules to OperationsPackage::ManageCrewRestPeriods;
	}
	action def ProvideLunarOrbitInsertionThrust :> Function {
		in currentStatus: VehicleStatus;
		out postBurnStatus: VehicleStatus;
		doc /* Fires the main engine to slow the spacecraft into an elliptical lunar orbit. The function CircularizeLunarOrbit covers the second, shorter burn that later makes the orbit circular. */
		#refinement dependency ProvideLunarOrbitInsertionThrust to OperationsPackage::ExecuteLOIBurn;
	}
	
	action def CircularizeLunarOrbit :> Function {
		in currentStatus: VehicleStatus;
		out circularizedStatus: VehicleStatus;
		doc /* Fires the main engine in a second, shorter burn in lunar orbit. The burn changes the elliptical orbit into a nearly circular orbit. */
		#refinement dependency CircularizeLunarOrbit to OperationsPackage::ExecuteLunarOrbitCircularizationBurn;
	}
	action def ControlLunarOrbitInsertionBurn :> Function {
		in currentStatus: VehicleStatus;
		out finalStatus: VehicleStatus;
		doc /* Guides the LOI burn to achieve the target orbit. */
		#refinement dependency ControlLunarOrbitInsertionBurn to OperationsPackage::ExecuteLOIBurn;
	}
	
	action def ControlCabinEnvironment :> Function {
		in currentStatus: VehicleStatus;
		doc /* Keeps the cabin atmosphere fit for the crew. It controls the cabin pressure, supplies oxygen, and removes carbon dioxide and other metabolic by-products from the air. It also collects and stores the metabolic waste of the crew. */
		#refinement dependency ControlCabinEnvironment to OperationsPackage::MonitorSpacecraftSystems;
	}
	action def GenerateAndDistributeElectricalPower :> Function {
		in currentStatus: VehicleStatus;
		doc /* Generates electrical power on board and supplies it to the primary buses of the vehicle. */
		#refinement dependency GenerateAndDistributeElectricalPower to OperationsPackage::MonitorSpacecraftSystems;
	}
	action def ControlThermalEnvironment :> Function {
		in currentStatus: VehicleStatus;
		doc /* Removes the heat of the crew and of the equipment and keeps the cabin and the equipment inside the temperature range that they need. */
		#refinement dependency ControlThermalEnvironment to OperationsPackage::MonitorSpacecraftSystems;
	}
	action def AlignInertialPlatform :> Function {
		in currentStatus: VehicleStatus;
		out alignedStatus: VehicleStatus;
		doc /* Sets the inertial platform of the guidance system to a known reference direction. The crew uses star sightings. On the lunar surface the crew also uses the gravity field of the Moon. */
		#refinement dependency AlignInertialPlatform to OperationsPackage::ConductLunarOrbitCheckouts;
		#refinement dependency AlignInertialPlatform to OperationsPackage::ConductLMPostLandingChecks;
	}
	action def PerformOrbitalSystemCheckouts :> Function {
		in currentStatus: VehicleStatus;
		out checkedVehicle: VehicleStatus;
		doc /* Performs system health checks while in lunar orbit. */
		#refinement dependency PerformOrbitalSystemCheckouts to OperationsPackage::ConductLunarOrbitCheckouts;
	}
	action def PrepareLanderForSeparation :> Function {
		in currentStatus: VehicleStatus;
		out preppedVehicle: VehicleStatus;
		doc /* Lets the crew transfer from the Command Module to the Lunar Module. Activates and configures the Lunar Module for independent flight. */
		#refinement dependency PrepareLanderForSeparation to OperationsPackage::PrepareLMforUndocking;
	}
	action def SeparateLanderFromOrbiter :> Function {
		in currentStatus: VehicleStatus;
		out lander: VehicleStatus;
		out orbiter: VehicleStatus;
		doc /* Physically separates the two spacecraft. */
		#refinement dependency SeparateLanderFromOrbiter to OperationsPackage::PerformLMUndocking;
	}
	action def ExecuteDescentOrbitInsertion :> Function {
		in currentStatus: VehicleStatus;
		out insertedStatus: VehicleStatus;
		doc /* Fires the descent engine of the Lunar Module in a short burn. The burn moves the lander from the circular lunar orbit into the lower descent orbit. */
		#refinement dependency ExecuteDescentOrbitInsertion to OperationsPackage::ExecuteDescentOrbitInsertion;
	}
	action def ExecuteDescentBurn :> Function {
		in currentStatus: VehicleStatus;
		out descentStatus: VehicleStatus;
		doc /* Manages the main engine burn for powered descent. */
		#refinement dependency ExecuteDescentBurn to OperationsPackage::ExecutePoweredDescentBurn;
	}
	action def AcquireLandingRadarData :> Function {
		in currentStatus: VehicleStatus;
		out radarData: VehicleStatus;
		doc /* Measures the altitude and the velocity of the lander relative to the lunar surface with the landing radar. */
		#refinement dependency AcquireLandingRadarData to OperationsPackage::MonitorDescentTelemetry;
	}
	action def ProcessDescentNavigation :> Function {
		in radarData: VehicleStatus;
		out navigationData: VehicleStatus;
		doc /* Combines the radar data with the inertial data of the lander. The result is the navigation information for the guidance system and for the crew. */
		#refinement dependency ProcessDescentNavigation to OperationsPackage::MonitorDescentTelemetry;
	}
	action def DisplayDescentData :> Function {
		in navigationData: VehicleStatus;
		doc /* Shows altitude and velocity data to the crew on the cockpit displays during the landing. */
		#refinement dependency DisplayDescentData to OperationsPackage::MonitorDescentTelemetry;
	}
	action def MonitorDescent :> Function {
		in currentStatus: VehicleStatus;
		out monitoredStatus: VehicleStatus;
		doc /* Lets the ground controllers track the altitude and velocity telemetry of the lander during the landing. */
		#refinement dependency MonitorDescent to OperationsPackage::MonitorDescentTelemetry;
	}
	action def SelectLandingSite :> Function {
		in currentStatus: VehicleStatus;
		out manualControl: Boolean;
		doc /* Lets the crew assess the landing site by eye at the point called low gate. The crew then decides to keep the automatic control or to take manual control for the landing. */
		#refinement dependency SelectLandingSite to OperationsPackage::PerformManualPiloting;
	}
	action def TouchDownAndShutDownEngine :> Function {
		in currentStatus: VehicleStatus;
		out vehicleOnSurface: VehicleStatus;
		doc /* Detects the contact of the landing probes with the lunar surface and stops the descent engine. The landing gear then takes the touchdown loads. */
		#refinement dependency TouchDownAndShutDownEngine to OperationsPackage::ExecutePoweredDescentBurn;
	}
	action def ManuallyPilotLander :> Function {
		in currentStatus: VehicleStatus;
		out pilotedStatus: VehicleStatus;
		doc /* Allows for manual control of the lander to avoid hazards. */
		#refinement dependency ManuallyPilotLander to OperationsPackage::PerformManualPiloting;
	}
	action def PerformPostLandingCheck :> Function {
		in currentStatus: VehicleStatus;
		doc /* Verifies the state of the vehicle after landing on the Moon. */
		#refinement dependency PerformPostLandingCheck to OperationsPackage::ConductLMPostLandingChecks;
	}
	action def PrepareForExtravehicularActivity :> Function {
		in currentStatus: VehicleStatus;
		doc /* Prepares the cabin and suits for surface exploration. */
		#refinement dependency PrepareForExtravehicularActivity to OperationsPackage::PrepareForEVA;
	}
	action def ProvideIndividualLifeSupport :> Function {
		doc /* Provides life support for a crew member on the lunar surface outside the lander. */
		#refinement dependency ProvideIndividualLifeSupport to OperationsPackage::PerformLunarEVA;
	}
	
	action def ConductSurfaceExploration :> Function {
		in currentStatus: VehicleStatus;
		doc /* The act of the crew operating on the lunar surface. */
		#refinement dependency ConductSurfaceExploration to OperationsPackage::PerformLunarEVA;
	}
	action def GatherLunarSamples :> Function {
		out samples: LunarSamples;
		doc /* Collects and stores geological samples. */
		#refinement dependency GatherLunarSamples to OperationsPackage::CollectLunarSamples;
	}
	action def DeploySurfaceExperiments :> Function {
		out deployedInstruments: ScientificInstrument;
		doc /* Sets up scientific instrument packages on the lunar surface. The function ReturnScientificData covers the data that the deployed instruments supply later. */
		#refinement dependency DeploySurfaceExperiments to OperationsPackage::DeployScientificInstruments;
	}
	action def ReturnScientificData :> Function {
		in deployedInstruments: ScientificInstrument;
		out scienceData: ScientificData;
		doc /* Sends the data of the deployed instruments to Earth. The ground network receives the data and relays it to the science teams. */
		#refinement dependency ReturnScientificData to OperationsPackage::DeployScientificInstruments;
	}
	
	action def CompleteExtravehicularActivity :> Function {
		in currentStatus: VehicleStatus;
		doc /* Concludes the surface exploration and has the crew re-enter the vehicle. */
		#refinement dependency CompleteExtravehicularActivity to OperationsPackage::ConcludeEVA;
	}
	
	action def ConductSurfaceRestPeriod :> Function {
		doc /* Manages the crew rest period while on the lunar surface. */
		#refinement dependency ConductSurfaceRestPeriod to OperationsPackage::ManageLunarSurfaceRestPeriod;
	}
	
	action def ExecuteAscentBurn :> Function {
		in currentStatus: VehicleStatus;
		out ascentVehicle: VehicleStatus;
		doc /* Fires the ascent engine to lift off from the Moon. */
		#refinement dependency ExecuteAscentBurn to OperationsPackage::ExecuteLunarAscentBurn;
	}
	
	action def CalculateRendezvousManeuvers :> Function {
		in currentStatus: VehicleStatus;
		out rendezvousPlan: VehicleStatus;
		doc /* Processes tracking data to compute the required burns for rendezvous. */
		#refinement dependency CalculateRendezvousManeuvers to OperationsPackage::PerformRendezvousManeuvers;
	}
	action def ExecuteRendezvousBurns :> Function {
		in rendezvousPlan: VehicleStatus;
		out proximalVehicle: VehicleStatus;
		doc /* Fires RCS thrusters to execute the rendezvous plan and approach the target vehicle. */
		#refinement dependency ExecuteRendezvousBurns to OperationsPackage::PerformRendezvousManeuvers;
	}
	
	action def ConnectSpacecraft :> Function {
		in currentStatus: VehicleStatus;
		out dockedVehicle: VehicleStatus;
		doc /* Performs the physical docking of the two vehicles. */
		#refinement dependency ConnectSpacecraft to OperationsPackage::ConductLMCSMDocking;
	}
	action def TransferCrewAndMaterials :> Function {
		in currentStatus: VehicleStatus;
		in samples: LunarSamples;
		out postTransferVehicle: VehicleStatus;
		doc /* Moves the crew and collected samples from the ascent stage to the main vehicle. */
		#refinement dependency TransferCrewAndMaterials to OperationsPackage::TransferCrewAndSamples;
	}
	action def DiscardAscentStage :> Function {
		in currentStatus: VehicleStatus;
		out finalVehicle: VehicleStatus;
		doc /* Jettisons the Lunar Module ascent stage. */
		#refinement dependency DiscardAscentStage to OperationsPackage::JettisonLM;
	}
	action def ExecuteTransearthBurn :> Function {
		in currentStatus: VehicleStatus;
		out finalStatus: VehicleStatus;
		doc /* Performs the major propulsive maneuver to leave lunar orbit for Earth. */
		#refinement dependency ExecuteTransearthBurn to OperationsPackage::ExecuteTEIBurn;
	}
	action def PrepareVehicleForReentry :> Function {
		in currentStatus: VehicleStatus;
		out finalStatus: VehicleStatus;
		doc /* Configures the main vehicle for atmospheric entry. */
		#refinement dependency PrepareVehicleForReentry to OperationsPackage::PrepareCMforReentry;
	}
	action def SeparateReturnCapsule :> Function {
		in currentStatus: VehicleStatus;
		out capsule: VehicleStatus;
		doc /* Jettisons the service module before entering the atmosphere. */
		#refinement dependency SeparateReturnCapsule to OperationsPackage::SeparateModules;
	}
	action def GuideAtmosphericEntry :> Function {
		in currentStatus: VehicleStatus;
		out reentryStatus: VehicleStatus;
		doc /* Controls the vehicle's trajectory through the atmosphere to manage heat and aim for the landing zone. */
		#refinement dependency GuideAtmosphericEntry to OperationsPackage::GuideReentryTrajectory;
	}
	action def DeployDecelerators :> Function {
		in currentStatus: VehicleStatus;
		out descentStatus: VehicleStatus;
		doc /* Deploys the parachute system to slow the vehicle for landing. */
		#refinement dependency DeployDecelerators to OperationsPackage::DeployParachutes;
	}
	action def PerformSplashdown :> Function {
		in currentStatus: VehicleStatus;
		out finalStatus: VehicleStatus;
		doc /* Manages the final water landing. */
		#refinement dependency PerformSplashdown to OperationsPackage::ConductSplashdownOperations;
	}
	action def RetrieveVehicleAndCrew :> Function {
		in currentStatus: VehicleStatus;
		out recoveredCrew: CrewStatus;
		out recoveredVehicle: VehicleStatus;
		doc /* Locates and recovers the crew and capsule from the ocean. */
		#refinement dependency RetrieveVehicleAndCrew to OperationsPackage::RetrieveCrewAndCM;
	}
	action def ExecuteQuarantine :> Function {
		in crew: CrewStatus;
		out securedCrew: CrewStatus;
		doc /* Implements biological isolation protocols for the crew. */
		#refinement dependency ExecuteQuarantine to OperationsPackage::InitiateQuarantineProcedures;
	}
	action def SecureReturnedSamples :> Function {
		in samples: LunarSamples;
		out finalSamples: LunarSamples;
		doc /* Secures the collected lunar materials for scientific study. */
		#refinement dependency SecureReturnedSamples to OperationsPackage::SecureLunarSamples;
	}
	action def JettisonLaunchEscapeTower :> Function {
		in currentStatus: VehicleStatus;
		out jettisonedStatus: VehicleStatus;
		doc /* Discards the unused launch escape tower from the spacecraft during ascent. */
		#refinement dependency JettisonLaunchEscapeTower to OperationsPackage::JettisonLaunchEscapeSystem;
	}
	action def InitiateAbort :> Function {
		in ascentStatus: VehicleStatus;
		out abortedStatus: VehicleStatus;
		doc /* Starts a launch abort on a command from the crew or from the automatic detection system during ascent. */
		#refinement dependency InitiateAbort to OperationsPackage::ManageAbortModes;
	}
	action def DiagnoseAndRecoverFromAlarm :> Function {
		in currentStatus: VehicleStatus;
		out recoveredStatus: VehicleStatus;
		doc /* Finds the cause of a computer alarm and restores normal operation so that the landing can continue. */
		#refinement dependency DiagnoseAndRecoverFromAlarm to OperationsPackage::RespondToProgramAlarms;
	}


	action def PerformLunarMission :> Function {
		in plan: MissionPlan;
		in vehicleSystem: VehicleStatus;
		in flightCrew: CrewStatus;
		out finalReport: MissionReport;
		doc /* The top-level function to transport a human crew to the lunar surface, enable exploration, and return them safely to Earth. */
		#refinement dependency PerformLunarMission to MissionPackage::Apollo11Mission;
		action outbound: ExecuteOutboundJourney :> subfunctions;
		action lunarOps: ConductLunarOperations :> subfunctions;
		action returnJourney: ExecuteReturnJourney :> subfunctions;

		view PerformLunarMissionView {
			expose PerformLunarMission::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def ExecuteOutboundJourney :> Function {
		in assembledSystem: VehicleStatus;
		in crew: CrewStatus;
		out vehicleInLunarOrbit: VehicleStatus;
		out crewInLunarOrbit: CrewStatus;
		doc /* To execute all operations required to travel from a pre-launch state on Earth to achieving a stable orbit around the Moon. */
		action prep: PrepareForLaunch :> subfunctions;
		action launch: LaunchToOrbit :> subfunctions;
		action tli: SetTranslunarCourse :> subfunctions;
		action coast: TraverseToMoon :> subfunctions;
		action loi: AchieveLunarOrbit :> subfunctions;

		view ExecuteOutboundJourneyView {
			expose ExecuteOutboundJourney::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def ConductLunarOperations :> Function {
		in vehicleInLunarOrbit: VehicleStatus;
		in crew: CrewStatus;
		out returnReadyVehicle: VehicleStatus;
		out returnReadyCrew: CrewStatus;
		out samples: LunarSamples;
		out science: ScientificData;
		doc /* To perform all operations in the lunar environment, including landing, exploration, and returning to the main vehicle in lunar orbit. */
		action prepLanding: PrepareForLanding :> subfunctions;
		action land: LandOnSurface :> subfunctions;
		action explore: ExploreLunarSurface :> subfunctions;
		action ascendAndDock: ReturnToOrbitAndDock :> subfunctions;

		view ConductLunarOperationsView {
			expose ConductLunarOperations::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def ExecuteReturnJourney :> Function {
		in returnReadyVehicle: VehicleStatus;
		in crew: CrewStatus;
		in samples: LunarSamples;
		out recoveredCrew: CrewStatus;
		out recoveredSamples: LunarSamples;
		doc /* To execute all operations required to leave lunar orbit, travel back to Earth, and safely recover the crew and mission assets. */
		action tei: SetTransearthCourse :> subfunctions;
		action coast: TraverseToEarth :> subfunctions;
		action land: ReenterAndLand :> subfunctions;
        action recover: RecoverCrewAndAssets :> subfunctions;

		view ExecuteReturnJourneyView {
			expose ExecuteReturnJourney::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def PrepareForLaunch :> Function {
		in assembledVehicle: VehicleStatus;
		in crew: CrewStatus;
		out launchReadyVehicle: VehicleStatus;
		out readyCrew: CrewStatus;
		doc /* Covers final ground preparations. Corresponds to the PrepareForMissionPhase. */
		#refinement dependency PrepareForLaunch to MissionPhasesPackage::PrepareForMissionPhase;
		action load: PerformPropellantLoading :> subfunctions;
		action board: PerformCrewIngress :> subfunctions;

		view PrepareForLaunchView {
			expose PrepareForLaunch::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def LaunchToOrbit :> Function {
		in launchReadyVehicle: VehicleStatus;
		out vehicleInEarthOrbit: VehicleStatus;
		doc /* Applies motive force to overcome gravity and achieve a stable Earth orbit. Corresponds to the LaunchPhase. */
		#refinement dependency LaunchToOrbit to MissionPhasesPackage::LaunchPhase;
		action countdown: ExecuteTerminalCountdown :> subfunctions;
		action provideThrust1: ProvideStage1Thrust :> subfunctions;
		action provideThrust2: ProvideStage2Thrust :> subfunctions;
		action separateStage: SeparateSpentStage :> subfunctions;
		action provideThrust3: ProvideOrbitInsertionThrust :> subfunctions;
		action guide: GuideAscentTrajectory :> subfunctions;
		action observe: ObserveAscentDataFromCockpit :> subfunctions;
		action analyze: AnalyzeLaunchTelemetryFromGround :> subfunctions;
		action jettisonTower: JettisonLaunchEscapeTower :> subfunctions;
		action initiateAbort: InitiateAbort :> subfunctions;

		view LaunchToOrbitView {
			expose LaunchToOrbit::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def SetTranslunarCourse :> Function {
		in vehicleInEarthOrbit: VehicleStatus;
		out vehicleOnTranslunarTrajectory: VehicleStatus;
		doc /* Checks the vehicle in Earth parking orbit, then executes a propulsive maneuver to leave Earth orbit and reconfigure the vehicle. The reconfiguration ends with the extraction of the Lunar Module and the disposal of the S-IVB stage. Corresponds to the TransLunarInjectionPhase. */
		#refinement dependency SetTranslunarCourse to MissionPhasesPackage::TransLunarInjectionPhase;
		action checkReadiness: VerifyReadinessForTranslunarInjection :> subfunctions;
		action burn: ProvideTranslunarInjectionThrust :> subfunctions;
		action control: ControlTranslunarInjectionBurn :> subfunctions;
		action executeTransposition: ExecuteTranspositionManeuver :> subfunctions;
		action provideAttitudeControlAndThrust: ProvideAttitudeControlThrust :> subfunctions;
		action dock: MechanicallyLatchModules :> subfunctions;
		action extractLander: ExtractLanderFromLaunchVehicle :> subfunctions;
		action disposeStage: DisposeOfUpperStage :> subfunctions;
		bind vehicleOnTranslunarTrajectory = extractLander.extractedStatus;

		view SetTranslunarCourseView {
			expose SetTranslunarCourse::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}
	
	action def TraverseToMoon :> Function {
		in vehicleOnTranslunarTrajectory: VehicleStatus;
		in crew: CrewStatus;
		out vehicleInLunarSphere: VehicleStatus;
		out crewInLunarSphere: CrewStatus;
		doc /* Navigates the vehicle across cislunar space. Corresponds to the TransLunarCoastPhase. */
		#refinement dependency TraverseToMoon to MissionPhasesPackage::TransLunarCoastPhase;
		action navigate: UpdateNavigationState :> subfunctions;
		action calculate: CalculateCourseCorrection :> subfunctions;
		action correct: ExecuteCourseCorrectionBurn :> subfunctions;
		action controlCabin: ControlCabinEnvironment :> subfunctions;
		action providePower: GenerateAndDistributeElectricalPower :> subfunctions;
		action controlThermal: ControlThermalEnvironment :> subfunctions;
		action monitorOnboard: MonitorOnboardSystems :> subfunctions;
		action monitorGround: MonitorDownlinkedTelemetry :> subfunctions;
		action comms: TransmitAndReceiveSpacecraftSignals :> subfunctions;
		action trackAndRelay: TrackAndRelayGroundSignals :> subfunctions;
		action rest: ManageCrewSchedules :> subfunctions;

		view TraverseToMoonView {
			expose TraverseToMoon::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def AchieveLunarOrbit :> Function {
		in vehicleInLunarSphere: VehicleStatus;
		out vehicleInStableLunarOrbit: VehicleStatus;
		doc /* Executes a propulsive maneuver for gravitational capture by the Moon into an elliptical orbit. A second burn then changes the orbit into a nearly circular orbit. Corresponds to the LunarOrbitInsertionPhase. */
		#refinement dependency AchieveLunarOrbit to MissionPhasesPackage::LunarOrbitInsertionPhase;
		action burn: ProvideLunarOrbitInsertionThrust :> subfunctions;
		action control : ControlLunarOrbitInsertionBurn :> subfunctions;
		action circularize: CircularizeLunarOrbit :> subfunctions;

		view AchieveLunarOrbitView {
			expose AchieveLunarOrbit::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def PrepareForLanding :> Function {
		in combinedVehicle: VehicleStatus;
		out separatedLander: VehicleStatus;
		out separatedOrbiter: VehicleStatus;
		doc /* Prepares and separates the landing vehicle from the main vehicle, then lowers the orbit of the landing vehicle for the descent. Corresponds to the LunarOrbitOperationsDescentPreparationPhase. */
		#refinement dependency PrepareForLanding to MissionPhasesPackage::LunarOrbitOperationsDescentPreparationPhase;
		action checkout: PerformOrbitalSystemCheckouts :> subfunctions;
		action alignPlatform: AlignInertialPlatform :> subfunctions;
		action prep: PrepareLanderForSeparation :> subfunctions;
		action undock: SeparateLanderFromOrbiter :> subfunctions;
		action insertDescentOrbit: ExecuteDescentOrbitInsertion :> subfunctions;

		view PrepareForLandingView {
			expose PrepareForLanding::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def LandOnSurface :> Function {
		in landingVehicle: VehicleStatus;
		out vehicleOnSurface: VehicleStatus;
		doc /* Executes a controlled, powered descent from lunar orbit to the surface. Corresponds to the PoweredDescentPhase. */
		#refinement dependency LandOnSurface to MissionPhasesPackage::PoweredDescentPhase;
		action burn: ExecuteDescentBurn :> subfunctions;
		action acquireData: AcquireLandingRadarData :> subfunctions;
		action processNavigation: ProcessDescentNavigation :> subfunctions;
		action displayData: DisplayDescentData :> subfunctions;
		action monitor: MonitorDescent :> subfunctions;
		action selectSite: SelectLandingSite :> subfunctions;
		action pilot: ManuallyPilotLander :> subfunctions;
		action touchDown: TouchDownAndShutDownEngine :> subfunctions;
		action diagnoseAlarm: DiagnoseAndRecoverFromAlarm :> subfunctions;

		view LandOnSurfaceView {
			expose LandOnSurface::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def ExploreLunarSurface :> Function {
		in vehicleOnSurface: VehicleStatus;
		out collectedSamples: LunarSamples;
		out deployedScience: ScientificData;
		doc /* Conducts all planned extravehicular activities on the Moon. Corresponds to the LunarSurfaceOperationsPhase. */
		#refinement dependency ExploreLunarSurface to MissionPhasesPackage::LunarSurfaceOperationsPhase;
		action postLand: PerformPostLandingCheck :> subfunctions;
		action alignPlatform: AlignInertialPlatform :> subfunctions;
		action controlCabin: ControlCabinEnvironment :> subfunctions;
		action providePower: GenerateAndDistributeElectricalPower :> subfunctions;
		action controlThermal: ControlThermalEnvironment :> subfunctions;
		action prepEva: PrepareForExtravehicularActivity :> subfunctions;
		action provideIndividualLifeSupport : ProvideIndividualLifeSupport :> subfunctions;
		action eva: ConductSurfaceExploration :> subfunctions;
		action collect: GatherLunarSamples :> subfunctions;
		action deploy: DeploySurfaceExperiments :> subfunctions;
		action returnData: ReturnScientificData :> subfunctions;
		action conclude: CompleteExtravehicularActivity :> subfunctions;
		action rest: ConductSurfaceRestPeriod :> subfunctions;

		view ExploreLunarSurfaceView {
			expose ExploreLunarSurface::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def ReturnToOrbitAndDock :> Function {
		in ascentVehicleOnSurface: VehicleStatus;
		in mainVehicleInOrbit: VehicleStatus;
		in samplesToTransfer: LunarSamples;
		out mainVehicleWithCrew: VehicleStatus;
		doc /* Leaves the lunar surface, achieves orbit, and physically connects with the primary vehicle. Corresponds to the LunarAscentRendezvousPhase. */
		#refinement dependency ReturnToOrbitAndDock to MissionPhasesPackage::LunarAscentRendezvousPhase;
		action ascend: ExecuteAscentBurn :> subfunctions;
		action calculate : CalculateRendezvousManeuvers :> subfunctions;
		action rendezvous: ExecuteRendezvousBurns :> subfunctions;
		action dock: ConnectSpacecraft :> subfunctions;
		action transfer: TransferCrewAndMaterials :> subfunctions;
		action jettison: DiscardAscentStage :> subfunctions;

		view ReturnToOrbitAndDockView {
			expose ReturnToOrbitAndDock::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def SetTransearthCourse :> Function {
		in mainVehicleInLunarOrbit: VehicleStatus;
		out vehicleOnTransearthTrajectory: VehicleStatus;
		doc /* Executes a propulsive maneuver to leave lunar orbit and begin the journey to Earth. Corresponds to the TransEarthInjectionPhase. */
		#refinement dependency SetTransearthCourse to MissionPhasesPackage::TransEarthInjectionPhase;
		action burn: ExecuteTransearthBurn :> subfunctions;

		view SetTransearthCourseView {
			expose SetTransearthCourse::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def TraverseToEarth :> Function {
		in vehicleOnTransearthTrajectory: VehicleStatus;
		out reentryReadyVehicle: VehicleStatus;
		doc /* Navigates the vehicle to Earth and prepares for reentry. Corresponds to the TransEarthCoastPhase. */
		#refinement dependency TraverseToEarth to MissionPhasesPackage::TransEarthCoastPhase;
		action navigate: UpdateNavigationState :> subfunctions;
		action calculate: CalculateCourseCorrection :> subfunctions;
		action correct: ExecuteCourseCorrectionBurn :> subfunctions;
		action controlCabin: ControlCabinEnvironment :> subfunctions;
		action providePower: GenerateAndDistributeElectricalPower :> subfunctions;
		action controlThermal: ControlThermalEnvironment :> subfunctions;
		action monitorSystems: MonitorOnboardSystems :> subfunctions;
		action monitorTelemetry : MonitorDownlinkedTelemetry :> subfunctions;
		action transmitAndReceive: TransmitAndReceiveSpacecraftSignals :> subfunctions;
		action trackAndRelay: TrackAndRelayGroundSignals :> subfunctions;
		action prep: PrepareVehicleForReentry :> subfunctions;

		view TraverseToEarthView {
			expose TraverseToEarth::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def ReenterAndLand :> Function {
		in reentryReadyVehicle: VehicleStatus;
		in crew: CrewStatus;
		out landedVehicle: VehicleStatus;
		out landedCrew: CrewStatus;
		doc /* Manages atmospheric entry and executes a safe landing. Corresponds to the ReentryLandingPhase. */
		#refinement dependency ReenterAndLand to MissionPhasesPackage::ReentryLandingPhase;
		action separate: SeparateReturnCapsule :> subfunctions;
		action guide: GuideAtmosphericEntry :> subfunctions;
		action deploy: DeployDecelerators :> subfunctions;
		action splashdown: PerformSplashdown :> subfunctions;

		view ReenterAndLandView {
			expose ReenterAndLand::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	action def RecoverCrewAndAssets :> Function {
		in landedVehicle: VehicleStatus;
		in samplesOnboard: LunarSamples;
		out securedCrew: CrewStatus;
		out securedSamples: LunarSamples;
		doc /* Retrieves the crew and vehicle and initiates post-mission protocols. Corresponds to the RecoveryQuarantinePhase. */
		#refinement dependency RecoverCrewAndAssets to MissionPhasesPackage::RecoveryQuarantinePhase;
		action retrieve: RetrieveVehicleAndCrew :> subfunctions;
		action quarantine: ExecuteQuarantine :> subfunctions;
		action secure: SecureReturnedSamples :> subfunctions;

		view RecoverCrewAndAssetsView {
			expose RecoverCrewAndAssets::*;
			render asInterconnectionDiagram;
			filter @SysML::ActionUsage;
		}
	}

	}
