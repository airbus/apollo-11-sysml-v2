//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package OperationsPackage {
	
	private import CoSMAPackage::*;

	action def LoadConsumablesAndPropellants :> Operation {
		doc /* The process of fueling the Saturn V rocket and loading all necessary consumables like oxygen and water into the spacecraft. */
	}
	action def TransferCrewToVehicle :> Operation {
		doc /* The operation where the flight crew moves from the crew quarters to the launch pad and ingresses the Command Module. */
	}

	action def PerformPreLaunchCountdown :> Operation {
		doc /* The synchronized sequence of checks and configurations performed in the terminal count, in the final hours and minutes leading up to liftoff.
			The loading of propellants and consumables is not part of this operation. The model has it in the operation LoadConsumablesAndPropellants of the preparation phase.
			In the real flight, the propellant loading was part of the main countdown. The main countdown started at T-28 h. Source: Saturn V Step-by-Step, main countdown entry (line 1050). */
	}
	action def ExecuteLaunchSequence :> Operation {
		doc /* The automated and monitored sequence of engine ignitions, vehicle ascent, and staging events that propel the vehicle into orbit. */
	}
	action def MonitorAscentTrajectory :> Operation {
		doc /* The continuous tracking of the vehicle's speed, altitude, and flight path during ascent to ensure it is following the correct trajectory. */
	}

	action def CheckOutInEarthParkingOrbit :> Operation {
		doc /* The check of the S-IVB stage, the Instrument Unit and the spacecraft while the vehicle coasts in Earth parking orbit, before the TLI burn.
			The coast lasts two or three revolutions. Source: AS-505 Saturn V Technical Information Summary (lines 117-119). Apollo 11 ignited the S-IVB again on the second revolution, at 02:44:16.2 (Chariots for Apollo, Apollo 11 Mission Events Sequence). */
	}
	action def ExecuteTLIBurn :> Operation {
		doc /* The critical engine burn of the S-IVB third stage to propel the spacecraft out of Earth orbit and onto a trajectory to the Moon. */
	}
	action def PerformTranspositionDockingExtraction :> Operation {
		doc /* The complex maneuver where the CSM separates, turns around, docks with the LM, and extracts it from the S-IVB stage. After the extraction, the S-IVB performs an evasive maneuver and a propellant dump. */
	}
	action def ConductMidCourseCorrections :> Operation {
		doc /* Small propulsive burns to refine the spacecraft's trajectory. The operation is part of both coast phases: the trans-lunar coast and the trans-Earth coast.
			Apollo 11 flew the first midcourse correction at 26:44:58.7 (trans-lunar coast) and the second at 150:29:57.4 (trans-Earth coast). Source: Chariots for Apollo, Apollo 11 Mission Events Sequence. */
	}
	action def MonitorSpacecraftSystems :> Operation {
		doc /* The continuous monitoring of all onboard systems by the crew and Mission Control to ensure vehicle health. */
	}
	action def CommunicateWithMissionControl :> Operation {
		doc /* The two-way exchange of voice, telemetry, and command data between the spacecraft and ground stations. */
	}
	action def ManageCrewRestPeriods :> Operation {
		doc /* The scheduling and management of sleep, meals, and downtime for the crew to ensure their health and performance. */
	}

	action def ExecuteLOIBurn :> Operation {
		doc /* The engine burn of the Service Module to slow the spacecraft, allowing it to be captured into an elliptical lunar orbit. Apollo 11 flew this burn at 75:49:50.4. The operation ExecuteLunarOrbitCircularizationBurn follows it. Source: Chariots for Apollo, Apollo 11 Mission Events Sequence. */
	}
	action def ExecuteLunarOrbitCircularizationBurn :> Operation {
		doc /* The second engine burn of the Service Module in lunar orbit. It changes the elliptical orbit into a nearly circular orbit. Apollo 11 flew this burn at 80:11:36.8.
			Source: Chariots for Apollo (lines 16461-16463) and the Apollo 11 Mission Events Sequence. */
	}
	action def ConductLunarOrbitCheckouts :> Operation {
		doc /* A series of system health checks performed on the CSM and LM while in lunar orbit. */
	}
	action def PrepareLMforUndocking :> Operation {
		doc /* The process of activating the Lunar Module's systems and configuring it for independent flight. The crew transfers from the Command Module to the Lunar Module. */
	}
	action def PerformLMUndocking :> Operation {
		doc /* The physical separation of the Lunar Module from the Command Module in lunar orbit. */
	}
	action def ExecuteDescentOrbitInsertion :> Operation {
		doc /* The short burn of the Lunar Module that moves it from the circular lunar orbit into the lower descent orbit, before powered descent. The Lunar Module descent engine makes the burn (as on Apollo 10, Chariots for Apollo lines 15070-15076).
			Apollo 11 flew this burn at 101:36:14.0. Source: Chariots for Apollo, Apollo 11 Mission Events Sequence. */
	}

	action def ExecutePoweredDescentBurn :> Operation {
		doc /* The continuous, throttleable engine burn of the LM Descent Stage to control the descent from orbit to the lunar surface. */
	}
	action def MonitorDescentTelemetry :> Operation {
		doc /* The real-time tracking of the LM's altitude and velocity during the landing phase. */
	}
	action def PerformManualPiloting :> Operation {
		doc /* The manual control of the LM by the Commander during the final phase of landing to avoid hazards. */
	}
	action def ConductLMPostLandingChecks :> Operation {
		doc /* A series of procedures performed after landing to safe the LM's systems and verify its integrity. */
	}
	action def PrepareForEVA :> Operation {
		doc /* The process of the crew donning their spacesuits and depressurizing the LM cabin for surface exploration. */
	}
	action def PerformLunarEVA :> Operation {
		doc /* The extravehicular activity where the crew operates on the lunar surface to explore and conduct experiments. */
	}
	action def CollectLunarSamples :> Operation {
		doc /* The task of gathering and storing rock and soil samples from the lunar surface. */
	}
	action def DeployScientificInstruments :> Operation {
		doc /* The setup of the Early Apollo Scientific Experiments Package (EASEP) on the lunar surface. */
	}
	action def ConcludeEVA :> Operation {
		doc /* The process of the crew re-entering the LM, stowing equipment, and closing the hatch. */
	}
	action def ManageLunarSurfaceRestPeriod :> Operation {
		doc /* The scheduled rest and sleep period for the crew while on the Moon. */
	}

	action def ExecuteLunarAscentBurn :> Operation {
		doc /* The firing of the LM Ascent Stage engine to lift off from the lunar surface and return to orbit. */
	}
	action def PerformRendezvousManeuvers :> Operation {
		doc /* A series of precise orbital maneuvers performed by the LM to match the orbit of and approach the CSM. */
	}
	action def ConductLMCSMDocking :> Operation {
		doc /* The physical connection of the LM Ascent Stage with the orbiting CSM. */
	}
	action def TransferCrewAndSamples :> Operation {
		doc /* The movement of the crew and collected lunar samples from the LM back into the Command Module. */
	}
	action def JettisonLM :> Operation {
		doc /* The final separation from the LM Ascent Stage, leaving it in lunar orbit. */
	}

	action def ExecuteTEIBurn :> Operation {
		doc /* The engine burn of the Service Module to propel the CSM out of lunar orbit and onto a trajectory back to Earth. */
	}
	action def PrepareCMforReentry :> Operation {
		doc /* Final checks and configurations of the Command Module in preparation for atmospheric entry. */
	}

	action def SeparateModules :> Operation {
		doc /* The pyrotechnic separation of the Command Module from the Service Module just before reentry. */
	}
	action def GuideReentryTrajectory :> Operation {
		doc /* The controlled, lifting flight of the Command Module through the atmosphere to manage heating and target the landing zone. */
	}
	action def DeployParachutes :> Operation {
		doc /* The sequential deployment of drogue and main parachutes to slow the Command Module for a safe splashdown. */
	}
	action def ConductSplashdownOperations :> Operation {
		doc /* The final water landing of the Command Module and the activation of its recovery systems. */
	}

	action def RetrieveCrewAndCM :> Operation {
		doc /* The location and recovery of the crew and capsule from the ocean by naval forces. */
	}
	action def InitiateQuarantineProcedures :> Operation {
		doc /* The implementation of biological isolation protocols for the crew, capsule, and samples upon their return. */
	}
	action def SecureLunarSamples :> Operation {
		doc /* The process of packaging and transporting the returned lunar samples to the Lunar Receiving Laboratory. */
	}

	action def JettisonLaunchEscapeSystem :> Operation {
		doc /* The crew action that jettisons the unused Launch Escape Tower and its Boost Protective Cover shortly after the second stage interstage separates. */
	}
	action def ManageAbortModes :> Operation {
		doc /* The tracking of the active abort mode during ascent. The abort mode sets how the spacecraft reacts to a launch abort. The Emergency Detection System can start an abort automatically, and later only the crew can start one. */
	}
	action def RespondToProgramAlarms :> Operation {
		doc /* The actions of the crew and flight control to find the cause of computer alarms during powered descent and to decide if the landing can continue. */
	}
}