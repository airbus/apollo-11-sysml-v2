//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package MissionPackage {

	private import CoSMAPackage::*;
	private import MissionPhasesPackage::*;
	private import Views::*;
	private import CapabilitiesPackage::*;
	private import SystemPackage::*;
	private import AstronautsPackage::*;
	private import FunctionsPackage::*;
	private import ContextPackage::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import SI::*;

	part def Apollo11Mission :> MannedSpaceMission {
		doc /* Apollo 11 was a spaceflight conducted from July 16 to 24, 1969, by the United States and launched by NASA. */
		
		comment source /* https://www.nasa.gov/history/apollo-11-mission-overview/ */
		
		part apollo11MissionSystem : Apollo11MissionSystem :> system;
		part apollo11MissionContext : Apollo11MissionContext :> context;
		part crew[3] : Astronaut, LogicalComponentsPackage::Crew :>> crew;

		perform action performLunarMission : PerformLunarMission;
		
		individual part commander : 'Neil Armstrong' :> crew;
		individual part commandModulePilot : 'Michael Collins' :> crew;
		individual part lunarModulePilot : 'Buzz Aldrin' :> crew;   
		
		attribute :>> plannedDuration = 195.3 [h] {
			doc /* Known mission duration: 8 days, 3 hours, 18 minutes. This value is the time from launch to splashdown. It does not include the preparation and the recovery and quarantine phases. */
		}

		comment cost /* All costs are estimations and more a best guess */        
		attribute :>> researchAndDevelopmentCost = 5E9 ['$'];
		attribute :>> manufacturingCost = 3E9 ['$'];
		attribute :>> operationsCost = 1E9 ['$'];
		attribute :>> personnelCost = 2E9 ['$'];
		
		requirement goToMoon : Goal {
			doc /* Perform a crewed lunar landing and return to Earth. */
		} :> goals;
		requirement flag : Goal {
			doc /* Put a USA flag on the moon. */
		} :> goals;
		requirement samples : Goal {
			doc /* Gather samples of lunar-surface materials and bring them back to Earth. */
		} :> goals;
		requirement pictures : Goal {
			doc /* Extensively photograph the lunar terrain, the deployed scientific equipment, the LM spacecraft, and each other, both with still and motion picture cameras. */
		} :> goals;
		requirement deploy : Goal {
			doc /* Deployment of a television camera to transmit signals to Earth; and deployment of a solar wind composition experiment, seismic experiment package and a Laser Ranging Retroreflector. */
		} :> goals;

		exhibit state apollo11Phases {

			// Declare the states used in this specific state machine
			state initial : Initial;
			state preparation : PrepareForMissionPhase;
			state launch : LaunchPhase;
			state tli : TransLunarInjectionPhase;
			state tlc : TransLunarCoastPhase;
			state loi : LunarOrbitInsertionPhase;
			state lunarOpsDescentPrep : LunarOrbitOperationsDescentPreparationPhase;
			state poweredDescent : PoweredDescentPhase;
			state lunarSurfaceOps : LunarSurfaceOperationsPhase;
			state lunarAscentRendezvous : LunarAscentRendezvousPhase;
			state tei : TransEarthInjectionPhase;
			state tec : TransEarthCoastPhase;
			state reentryLanding : ReentryLandingPhase;
			state recoveryQuarantine : RecoveryQuarantinePhase;
			state final : MissionComplete;
			
			transition first initial then preparation;
			
			transition first preparation accept PreparationPhaseCompletedNotification then launch {
				doc /* if "all preparations concluded successfully, including the loading of propellants and consumables and the crew ingress"
					*/
			}


			transition first launch accept LaunchPhaseCompletedNotification then tli {
				doc /* if "Successful insertion into stable Earth parking orbit" and
					"Astronauts report systems nominal after insertion"
					*/
			}

			transition first tli accept TransLunarInjectionPhaseCompletedNotification then tlc {
				doc /* if "Checkout in Earth parking orbit complete: all spacecraft systems verified 'nominal' or 'go' for TLI" and
					"Astronauts report systems nominal and ready for TLI" and
					"Ground stations confirm accurate tracking and TLI burn parameters" and
					"Successful S-IVB TLI burn" and
					"Mission Control confirms free-return trajectory to Moon" and
					"Successful CSM separation, transposition, docking, and LM extraction" and
					"S-IVB stage successfully targeted for disposal"
					*/
			}

			transition first tlc accept TransLunarCoastPhaseCompletedNotification then loi {
				doc /* if "Spacecraft reaches precise LOI burn point" and
					"All CSM systems (SPS engine) verified 'green' and ready for LOI" and
					"Final navigation updates confirm precise trajectory and burn parameters" and
					"Astronauts completed pre-LOI checklists"
					*/
			}

			transition first loi accept LunarOrbitInsertionPhaseCompletedNotification then lunarOpsDescentPrep {
				doc /* if "Successful first LOI burn, achieving elliptical lunar orbit" and
						"Successful circularization burn, achieving nearly circular lunar orbit" and
						"Mission Control confirms planned lunar orbit" and
						"Post-LOI checks confirm no anomalies"
					*/
			}

			transition  first lunarOpsDescentPrep accept LunarOrbitOperationsDescentPreparationPhaseCompletedNotification then poweredDescent {
				doc /* if "Astronauts transferred into LM and systems activated" and
					"LM successfully undocked from CSM (visual integrity confirmed)" and
					"Landing site deemed acceptable by crew and Mission Control" and
					"Successful descent orbit insertion burn" and
					"Final navigation updates confirm precise descent trajectory and targeting" and
					"Mission Control gives final 'GO' for Powered Descent"
					*/
			}

			transition first poweredDescent accept PoweredDescentPhaseCompletedNotification then lunarSurfaceOps {
				doc /* if "LM descent stage makes soft landing ('The Eagle has landed!')" and
					"LM integrity confirmed (upright, stable, systems nominal)" and
					"Astronauts safe, healthy, and ready for surface operations" and
					"Adequate consumables remain for abort or planned ascent" and
					"Crew provides initial observations of landing site"
					*/
			}

			transition first lunarSurfaceOps accept LunarSurfaceOperationsPhaseCompletedNotification then lunarAscentRendezvous {
				doc /* if "All planned EVA activities successfully completed" and
					"Both astronauts safely re-entered LM" and
					"LM cabin successfully repressurized" and
					"All LM ascent stage systems confirmed ready for launch" and
					"Sufficient power and propellant for ascent and rendezvous" and
					"Lunar orbital mechanics align for rendezvous"
					*/
			}

			transition first lunarAscentRendezvous accept LunarAscentRendezvousPhaseCompletedNotification then tei {
				doc /* if "LM ascent stage successfully launched and achieved stable lunar orbit" and
					"LM ascent stage successfully rendezvoused and docked with CSM" and
					"Armstrong, Aldrin, and lunar samples transferred back into CSM" and
					"LM ascent stage successfully undocked and jettisoned" and
					"CSM (with all three astronauts) confirmed ready for TEI burn"
					*/
			}

			transition first tei accept TransEarthInjectionPhaseCompletedNotification then tec {
				doc /* if "Successful TEI burn, achieving trans-Earth trajectory" and
					"Mission Control confirms proper return path to Earth" and
					"SPS engine is permanently shut down"
					*/
			}

			transition first tec accept TransEarthCoastPhaseCompletedNotification then reentryLanding {
				doc /* if "CM aligned for atmospheric re-entry" and
				"Final navigation updates confirm precise re-entry trajectory and landing zone" and
				"All Command Module re-entry systems verified 'go'" and
				"Recovery forces in position and landing zone clear"
				*/
			}

			transition first reentryLanding accept ReentryLandingPhaseCompletedNotification then recoveryQuarantine {
				doc /* if "CM splashes down safely in targeted recovery area" and
					"Astronauts report safe and healthy in capsule" and
					"CM flotation systems active and stable" and
					"Recovery forces have visually acquired CM"
					*/
			}

			transition first recoveryQuarantine accept RecoveryQuarantinePhaseCompletedNotification then final {
				doc /* if "Astronauts extracted to MQF, CM retrieved" and
					"Lunar samples secured and transferred to MQF" and
					"Preliminary health checks of astronauts nominal" and
					"21-day quarantine period officially begins"
					*/
			}

		} :>> phases;

		part programmaticAndPublicAffairsManagement:ProgrammaticAndPublicAffairsManagement :> requiredCapabilities;
		part heavyLiftLaunch:HeavyLiftLaunch :> requiredCapabilities;
		part multiStagePropulsion:MultiStagePropulsion :> requiredCapabilities;
		part precisionOrbitalMechanics:PrecisionOrbitalMechanics :> requiredCapabilities;
		part atmosphericReentryAndLanding:AtmosphericReentryAndLanding :> requiredCapabilities;
		part deepSpaceHabitationAndLifeSupport:DeepSpaceHabitationAndLifeSupport :> requiredCapabilities;
		part autonomousAndAssistedNavigationGuidanceAndControl:AutonomousAndAssistedNavigationGuidanceAndControl :> requiredCapabilities;
		part inSpacePropulsion:InSpacePropulsion :> requiredCapabilities;
		part powerGenerationAndDistribution:PowerGenerationAndDistribution :> requiredCapabilities;
		part lunarSurfaceLandingAndAscent:LunarSurfaceLandingAndAscent :> requiredCapabilities;
		part globalTrackingAndCommunication:GlobalTrackingAndCommunication :> requiredCapabilities;
		part realtimeMissionControl:RealtimeMissionControl :> requiredCapabilities;
		part contingencyPlanningAndRapidResponse:ContingencyPlanningAndRapidResponse :> requiredCapabilities;
		part crewTrainingAndSimulation:CrewTrainingAndSimulation :> requiredCapabilities;
		part humanPerformanceUnderExtremeStress:HumanPerformanceUnderExtremeStress :> requiredCapabilities;
		part complexSoftwareDevelopment:ComplexSoftwareDevelopment :> requiredCapabilities;
		part complexLogisticsAndIntegration:ComplexLogisticsAndIntegration :> requiredCapabilities;
		part launchOperationsManagement:LaunchOperationsManagement :> requiredCapabilities;
		part adaptabilityAndProblemSolving:AdaptabilityAndProblemSolving :> requiredCapabilities;
		part extravehicularActivitySupport:ExtravehicularActivitySupport :> requiredCapabilities;
		part lunarMobility:LunarMobility :> requiredCapabilities;
		part scientificDataAcquisitionAndSampleReturn:ScientificDataAcquisitionAndSampleReturn :> requiredCapabilities;
		part planetaryProtectionPractice:PlanetaryProtectionPractice :> requiredCapabilities;
		part robustCommunicationAndTelemetry:RobustCommunicationAndTelemetry :> requiredCapabilities;
		part toolDevelopment:ToolDevelopment :> requiredCapabilities;

		connection : CapabilityToGoalDerivation {
			end :>> capability ::> programmaticAndPublicAffairsManagement;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> heavyLiftLaunch;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> multiStagePropulsion;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> precisionOrbitalMechanics;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> atmosphericReentryAndLanding;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> deepSpaceHabitationAndLifeSupport;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> autonomousAndAssistedNavigationGuidanceAndControl;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> inSpacePropulsion;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> powerGenerationAndDistribution;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> lunarSurfaceLandingAndAscent;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> lunarSurfaceLandingAndAscent;
			end :>> goals ::> samples;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> lunarSurfaceLandingAndAscent;
			end :>> goals ::> deploy;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> globalTrackingAndCommunication;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> realtimeMissionControl;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> contingencyPlanningAndRapidResponse;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> crewTrainingAndSimulation;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> humanPerformanceUnderExtremeStress;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> humanPerformanceUnderExtremeStress;
			end :>> goals ::> pictures;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> complexSoftwareDevelopment;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> complexLogisticsAndIntegration;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> launchOperationsManagement;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> adaptabilityAndProblemSolving;
			end :>> goals ::> goToMoon;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> extravehicularActivitySupport;
			end :>> goals ::> flag;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> extravehicularActivitySupport;
			end :>> goals ::> samples;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> extravehicularActivitySupport;
			end :>> goals ::> pictures;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> extravehicularActivitySupport;
			end :>> goals ::> deploy;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> lunarMobility;
			end :>> goals ::> flag;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> scientificDataAcquisitionAndSampleReturn;
			end :>> goals ::> samples;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> scientificDataAcquisitionAndSampleReturn;
			end :>> goals ::> pictures;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> scientificDataAcquisitionAndSampleReturn;
			end :>> goals ::> deploy;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> planetaryProtectionPractice;
			end :>> goals ::> samples;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> robustCommunicationAndTelemetry;
			end :>> goals ::> pictures;
		} :> capabilityToGoals;
		connection : CapabilityToGoalDerivation {
			end :>> capability ::> toolDevelopment;
			end :>> goals ::> deploy;
		} :> capabilityToGoals;
	}

	view Apollo11MissionPhasesView {
		expose Apollo11Mission::apollo11Phases::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
}