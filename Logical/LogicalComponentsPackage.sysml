//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package LogicalComponentsPackage {

	private import CoSMAPackage::*;
	private import FunctionsPackage::*;
	private import Views::*;

	part def LaunchSystem :> LogicalComponent {
		doc /* This system's sole purpose is to propel the payload from Earth's surface onto a precise path to the Moon. It is responsible for all functions related to ascent and injection into a translunar trajectory. */
		perform action provideStage1Thrust : ProvideStage1Thrust;
		perform action provideStage2Thrust : ProvideStage2Thrust;
		perform action provideOrbitInsertionThrust : ProvideOrbitInsertionThrust;
		perform action separateSpentStage : SeparateSpentStage;
		perform action guideAscentTrajectory : GuideAscentTrajectory;
		perform action disposeOfUpperStage : DisposeOfUpperStage;
		perform action provideTranslunarInjectionThrust : ProvideTranslunarInjectionThrust;
		perform action controlTranslunarInjectionBurn : ControlTranslunarInjectionBurn;
	}

	part def CommandServiceModuleSystem :> LogicalComponent {
		doc /* The orbiting vehicle of the Apollo spacecraft. It carries the crew to the Moon and back. It provides the propulsion for lunar orbit insertion and transearth injection, latches to the Lunar Module, extracts it from the launch vehicle, returns the crew through the atmosphere and lands in the ocean. */
		perform action provideAttitudeControlThrust : ProvideAttitudeControlThrust;
		perform action mechanicallyLatchModules : MechanicallyLatchModules;
		perform action extractLanderFromLaunchVehicle : ExtractLanderFromLaunchVehicle;
		perform action executeCourseCorrectionBurn : ExecuteCourseCorrectionBurn;
		perform action transmitAndReceiveSpacecraftSignals : TransmitAndReceiveSpacecraftSignals;
		perform action provideLunarOrbitInsertionThrust : ProvideLunarOrbitInsertionThrust;
		perform action controlLunarOrbitInsertionBurn : ControlLunarOrbitInsertionBurn;
		perform action circularizeLunarOrbit : CircularizeLunarOrbit;
		perform action executeTransearthBurn : ExecuteTransearthBurn;
		perform action separateReturnCapsule : SeparateReturnCapsule;
		perform action deployDecelerators : DeployDecelerators;
		perform action performSplashdown : PerformSplashdown;
	}

	part def LunarModuleSystem :> LogicalComponent {
		doc /* The landing vehicle of the Apollo spacecraft. It separates from the orbiter, descends to the surface, supports the surface stay, ascends, rendezvous with the orbiter and discards the ascent stage. */
		perform action separateLanderFromOrbiter : SeparateLanderFromOrbiter;
		perform action executeDescentBurn : ExecuteDescentBurn;
		perform action executeDescentOrbitInsertion : ExecuteDescentOrbitInsertion;
		perform action touchDownAndShutDownEngine : TouchDownAndShutDownEngine;
		perform action executeAscentBurn : ExecuteAscentBurn;
		perform action executeRendezvousBurns : ExecuteRendezvousBurns;
		perform action discardAscentStage : DiscardAscentStage;
	}

	part def GuidanceNavigationAndControlSystem :> LogicalComponent {
		doc /* The guidance, navigation and control of both spacecraft vehicles. It keeps the navigation state, aligns the inertial platform, calculates the course corrections and rendezvous maneuvers, processes the landing radar data and guides the atmospheric entry. */
		perform action updateNavigationState : UpdateNavigationState;
		perform action alignInertialPlatform : AlignInertialPlatform;
		perform action calculateCourseCorrection : CalculateCourseCorrection;
		perform action calculateRendezvousManeuvers : CalculateRendezvousManeuvers;
		perform action acquireLandingRadarData : AcquireLandingRadarData;
		perform action processDescentNavigation : ProcessDescentNavigation;
		perform action guideAtmosphericEntry : GuideAtmosphericEntry;
	}

	part def EnvironmentalControlAndPowerSystem :> LogicalComponent {
		doc /* The life support, thermal control and electrical power of the spacecraft vehicles. */
		perform action controlCabinEnvironment : ControlCabinEnvironment;
		perform action generateAndDistributeElectricalPower : GenerateAndDistributeElectricalPower;
		perform action controlThermalEnvironment : ControlThermalEnvironment;
	}

	part def Spacecraft :> LogicalComponent {
		doc /* This system comprises the vehicles that travel to, operate at, and return from the Moon. It handles all functions related to in-space travel, landing, and returning through Earth's atmosphere. It has no function of its own. The functions are allocated to the four parts. */
		part commandServiceModuleSystem : CommandServiceModuleSystem;
		part lunarModuleSystem : LunarModuleSystem;
		part guidanceNavigationAndControl : GuidanceNavigationAndControlSystem;
		part environmentalControlAndPower : EnvironmentalControlAndPowerSystem;
	}

	part def LaunchOperationsSystem :> LogicalComponent {
		doc /* The Earth-based facilities and personnel that prepare the vehicle and the crew and control the launch until the launch vehicle clears the tower. */
		perform action performPropellantLoading : PerformPropellantLoading;
		perform action performCrewIngress : PerformCrewIngress;
		perform action executeTerminalCountdown : ExecuteTerminalCountdown;
		perform action analyzeLaunchTelemetryFromGround : AnalyzeLaunchTelemetryFromGround;
	}

	part def MissionOperationsSystem :> LogicalComponent {
		doc /* The Earth-based facilities and personnel that control the flight after the launch. They watch the telemetry and decide on the main steps of the mission. */
		perform action monitorDownlinkedTelemetry : MonitorDownlinkedTelemetry;
		perform action verifyReadinessForTranslunarInjection : VerifyReadinessForTranslunarInjection;
		perform action monitorDescent : MonitorDescent;
	}

	part def RecoveryOperationsSystem :> LogicalComponent {
		doc /* The forces that take the crew and the Command Module out of the sea after the splashdown. */
		perform action retrieveVehicleAndCrew : RetrieveVehicleAndCrew;
	}

	part def QuarantineOperationsSystem :> LogicalComponent {
		doc /* The facility that keeps the returned crew in quarantine. */
		perform action executeQuarantine : ExecuteQuarantine;
	}

	part def SampleCurationSystem :> LogicalComponent {
		doc /* The facility that receives, stores and studies the returned lunar samples. */
		perform action secureReturnedSamples : SecureReturnedSamples;
	}

	part def GroundSupportSystem :> LogicalComponent {
		doc /* This system is the Earth-based infrastructure and personnel that manage, control, and support the mission from start to finish. It has one logical component for each group of ground functions. The functions are allocated to these components, so that a ground facility does not take the functions of other facilities. */
		part launchOperations : LaunchOperationsSystem;
		part missionOperations : MissionOperationsSystem;
		part recoveryOperations : RecoveryOperationsSystem;
		part quarantineOperations : QuarantineOperationsSystem;
		part sampleCuration : SampleCurationSystem;
	}

	part def DataTransmissionNetwork :> LogicalComponent {
		doc /* The system to relay and transmit data between the SoS elements. */
		perform action trackAndRelayGroundSignals : TrackAndRelayGroundSignals;
		perform action returnScientificData : ReturnScientificData;
	}

	part def EVASystem :> LogicalComponent {
		doc /* This system consists of the personal equipment required for an astronaut to live and work in the vacuum of space on the lunar surface. */
		perform action provideIndividualLifeSupport: ProvideIndividualLifeSupport;
	}

	part def Crew :> LogicalComponent {
		doc /* This system represents the human operators who pilot the spacecraft, conduct experiments, and make real-time decisions. */
		perform action observeAscentDataFromCockpit : ObserveAscentDataFromCockpit;
		perform action verifyReadinessForTranslunarInjection : VerifyReadinessForTranslunarInjection;
		perform action executeTranspositionManeuver : ExecuteTranspositionManeuver;
		perform action monitorOnboardSystems : MonitorOnboardSystems;
		perform action manageCrewSchedules : ManageCrewSchedules;
		perform action performOrbitalSystemCheckouts : PerformOrbitalSystemCheckouts;
		perform action prepareLanderForSeparation : PrepareLanderForSeparation;
		perform action displayDescentData : DisplayDescentData;
		perform action selectLandingSite : SelectLandingSite;
		perform action manuallyPilotLander : ManuallyPilotLander;
		perform action performPostLandingCheck : PerformPostLandingCheck;
		perform action prepareForExtravehicularActivity : PrepareForExtravehicularActivity;
		perform action conductSurfaceExploration : ConductSurfaceExploration;
		perform action gatherLunarSamples : GatherLunarSamples;
		perform action deploySurfaceExperiments : DeploySurfaceExperiments;
		perform action completeExtravehicularActivity : CompleteExtravehicularActivity;
		perform action conductSurfaceRestPeriod : ConductSurfaceRestPeriod;
		perform action connectSpacecraft : ConnectSpacecraft;
		perform action transferCrewAndMaterials : TransferCrewAndMaterials;
		perform action prepareVehicleForReentry : PrepareVehicleForReentry;
		perform action jettisonLaunchEscapeTower : JettisonLaunchEscapeTower;
		perform action initiateAbort : InitiateAbort;
		perform action diagnoseAndRecoverFromAlarm : DiagnoseAndRecoverFromAlarm;
	}

	view LogicalComponentsView {
		expose LogicalComponentsPackage::*;
		render asInterconnectionDiagram;
		filter @SysML::PartDefinition;
	}
}