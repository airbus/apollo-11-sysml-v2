//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package Apollo11MissionExecutionPackage {
	
	private import SI::*;
	private import ISQ::*;
	private import Time::*;
	private import ScalarValues::*;
	private import MissionPackage::*;
	private import FunctionsPackage::*;
	private import SystemPackage::*;
	private import LogicalComponentsPackage::*;
	private import ContextPackage::*;
	private import OccurrenceFunctions::*;
	private import TechnicalComponentsPackage::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;

	occurrence def MissionEventSnapshot {
		doc /* Base definition of all event snapshots in the timeline. Each snapshot gives its mission time with the redefined attribute missionTime. The time is the Mission Elapsed Time: it is zero at liftoff and negative before liftoff. */
		attribute missionTime :> ISQ::time;
	}

	individual part def Apollo11MissionIndividual :> Apollo11Mission {
		attribute crewReturnedSafely : ScalarValues::Boolean;
		attribute softLandingAchieved : ScalarValues::Boolean;
		attribute requiredSamplesReturned : ScalarValues::Boolean;
		attribute instrumentsDeployed : ScalarValues::Boolean;
	}

	individual part apollo11MissionIndividual[1] : Apollo11MissionIndividual {
		doc /* A timeline representing the key events of the actual Apollo 11 mission from July 16, 1969, to July 24, 1969. */

		timeslice crewIngress {
			doc /* The flight crew enters the Command Module 'Columbia'. */
			assert constraint { isDuring(apollo11Phases.preparation) }
			first atIngress then atIngressComplete;
			snapshot atIngress : MissionEventSnapshot {
				doc /* The flight crew begins entering the Command Module 'Columbia'. */
				attribute :>> missionTime = -9000 [s];
				snapshot missionSystemAtIngress :> apollo11MissionSystem {
					part :>> spaceSuits[2];
					part :>> spacecraft {
						part :>> csm {
							part :>> commandModule {
								attribute cabinPressure :> ISQ::pressure = 101 ['kPa'];
								attribute oxygenLevel :> ratio = 21['%'];
							}
						}
					}
					part :>> groundSegment {
						part :>> launchComplex39A {
							perform LaunchOperationsSystem::performCrewIngress :>> performCrewIngress;
						}
					}
				}
				snapshot crewAtIngress :> crew {
					attribute location: String = "Ingressing Command Module 'Columbia'";
					attribute status: String = "Performing pre-flight checks";
				}
			}
			snapshot atIngressComplete : MissionEventSnapshot {
				doc /* Crew is secured and the Command Module hatch is sealed. The time is approximate. Source: Saturn V Step-by-Step, countdown table. */
				attribute :>> missionTime = -7200 [s];
				snapshot missionSystemAtIngressComplete :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							part :>> commandModule {
								attribute cabinPressure :> ISQ::pressure = 101 ['kPa'];
								attribute oxygenLevel :> ratio = 60['%'];
							}
						}
					}
				}
			}
		}
		
		then timeslice liftoff {
			doc /* This timeslice covers the ascent through Earth's atmosphere. */
			assert constraint { isDuring(apollo11Phases.launch) }
			first atT0 then atSICSeparation;
			first atSICSeparation then atSIIIgnition;
			first atSIIIgnition then atLaunchEscapeTowerJettison;
			first atLaunchEscapeTowerJettison then atCabinPressureRelief;
			first atCabinPressureRelief then atSIISeparation;
			first atSIISeparation then atParkingOrbitInsertion;
			snapshot atT0 : MissionEventSnapshot {
				doc /* State Activation: LaunchPhase begins with liftoff. */
				attribute :>> missionTime = 0 [s];
				snapshot missionSystemAtT0 :> apollo11MissionSystem {
					attribute earthFixedVelocity :> ISQ::speed = 0 ['m⋅s⁻¹'] {
						doc /* Speed relative to the rotating Earth. */
					}
					part :>> launchVehicle {
						part :>> stage1 {
							attribute liftoffThrust :> ISQ::force = launchVehicle.stage1.thrustSeaLevel {
								doc /* The sum of the five F-1 sea-level thrust values. */
							}
						}
						perform LaunchSystem::provideStage1Thrust :>> provideStage1Thrust;
						perform LaunchSystem::guideAscentTrajectory :>> guideAscentTrajectory;
					}
					part :>> groundSegment {
						part :>> launchComplex39A {
							perform LaunchOperationsSystem::analyzeLaunchTelemetryFromGround :>> analyzeLaunchTelemetryFromGround;
						}
					}
				}
				snapshot crewAtT0 :> crew {
					perform Crew::observeAscentDataFromCockpit :>> observeAscentDataFromCockpit;
				}
			}
			snapshot atSICSeparation : MissionEventSnapshot {
				doc /* Separation Event: The S-IC first stage separates. The time is the S-IC engine cutoff at +2m 41.66s. Source: Saturn V Step-by-Step. */
				attribute :>> missionTime = 162 [s];
				snapshot missionSystemAtS1Sep :> apollo11MissionSystem {
					attribute earthFixedVelocity :> ISQ::speed = 2400 ['m⋅s⁻¹'] {
						doc /* Probably relative to the rotating Earth (S-IC maximum velocity 7,882.9 ft/s, Saturn V Step-by-Step). The inertial speed at S-IC cutoff is 9,068.6 ft/s. */
					}
					attribute altitude :> ISQ::length = 66.1 ['km'] {
						doc /* 35.7 nautical miles at S-IC cutoff. */
					}
					part :>> launchVehicle {
						perform LaunchSystem::provideStage2Thrust :>> provideStage2Thrust;
					}
				}
			}
			snapshot atSIIIgnition : MissionEventSnapshot {
				doc /* The S-II second stage ignition command. Source: Chariots for Apollo, event table (S-II engine ignition (command), 00:02:43.0). */
				attribute :>> missionTime = 163.0 [s];
				snapshot missionSystemAtS2Ignition :> apollo11MissionSystem {
					part :>> launchVehicle {
						perform LaunchSystem::provideStage2Thrust :>> provideStage2Thrust;
					}
				}
			}
			snapshot atLaunchEscapeTowerJettison : MissionEventSnapshot {
				doc /* The launch escape tower is jettisoned. Source: Chariots for Apollo, event table (00:03:17.9). */
				attribute :>> missionTime = 197.9 [s];
				snapshot crewAtLaunchEscapeTowerJettison :> crew {
					perform Crew::jettisonLaunchEscapeTower :>> jettisonLaunchEscapeTower;
				}
			}
			snapshot atCabinPressureRelief : MissionEventSnapshot {
				doc /* The cabin pressure relief valve closes at about 5 psi. The time is approximate. Source: Saturn V Step-by-Step, ascent events. */
				attribute :>> missionTime = 300 [s];
				snapshot missionSystemAtCabinPressureRelief :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							part :>> commandModule {
								attribute cabinPressure :> ISQ::pressure = 34 ['kPa'];
							}
						}
					}
				}
			}
			snapshot atSIISeparation : MissionEventSnapshot {
				doc /* Separation Event: The S-II second stage separates. Source: Saturn V Step-by-Step, +9m 9s. */
				attribute :>> missionTime = 549 [s];
				snapshot missionSystemAtS2Sep :> apollo11MissionSystem {
					attribute inertialVelocity :> ISQ::speed = 6800 ['m⋅s⁻¹'] {
						doc /* Speed relative to inertial space. The source value at S-II cutoff is 22,690.6 ft/s (6,916 m/s). */
					}
					attribute altitude :> ISQ::length = 187.2 ['km'] {
						doc /* 101.1 nautical miles. */
					}
					part :>> launchVehicle {
						perform LaunchSystem::provideOrbitInsertionThrust :>> provideOrbitInsertionThrust;
					}
				}
			}
			snapshot atParkingOrbitInsertion : MissionEventSnapshot {
				doc /* The first S-IVB burn ends and the vehicle is in the Earth parking orbit. The launch phase ends here. Source: Chariots for Apollo, event table (S-IVB engine cutoff, 00:11:39.3); Saturn V Step-by-Step (parking orbit 100.4 x 98.9 nautical miles). The time between this snapshot and the TLI snapshot is the coast in the parking orbit. */
				attribute :>> missionTime = 699.3 [s];
				snapshot missionSystemAtParkingOrbitInsertion :> apollo11MissionSystem {
					attribute status: String = "In Earth parking orbit";
					part :>> launchVehicle {
						perform LaunchSystem::provideOrbitInsertionThrust :>> provideOrbitInsertionThrust;
					}
				}
			}
		}

		then timeslice translunarInjection {
			doc /* This timeslice covers the burn to leave Earth orbit. */
			assert constraint { isDuring(apollo11Phases.tli) }
			first atTLI then atTLIComplete;
			snapshot atTLI : MissionEventSnapshot {
				doc /* State Activation: TransLunarInjectionPhase begins with the S-IVB burn. Source: Saturn V Step-by-Step, S-IVB second ignition. */
				attribute :>> missionTime = 9856.2 [s];
				snapshot missionSystemAtTLI :> apollo11MissionSystem {
					part :>> launchVehicle {
						part :>> stage3 {
							attribute engineStatus: String = "Burning";
						}
						perform LaunchSystem::provideTranslunarInjectionThrust :>> provideTranslunarInjectionThrust;
						perform LaunchSystem::controlTranslunarInjectionBurn :>> controlTranslunarInjectionBurn;
					}
				}
			}
			snapshot atTLIComplete : MissionEventSnapshot {
				doc /* The TLI burn is complete, placing the vehicle on a translunar trajectory. Source: Saturn V Step-by-Step, S-IVB second cutoff command. */
				attribute :>> missionTime = 10203.1 [s];
				snapshot missionSystemAtTLIEnd :> apollo11MissionSystem {
					attribute status: String = "Translunar trajectory established";
					attribute inertialVelocity :> ISQ::speed = 10840 ['m⋅s⁻¹'] {
						doc /* Speed relative to inertial space. */
					}
				}
			}
		}

		then timeslice transpositionAndDocking {
			doc /* This timeslice covers the CSM/LM docking and extraction maneuver. */
			assert constraint { isDuring(apollo11Phases.tli) }
			first atCSMSeparation then atCSMLMDocking;
			first atCSMLMDocking then atExtractionComplete;
			snapshot atCSMSeparation : MissionEventSnapshot {
				doc /* Separation Event: The CSM separates from the S-IVB/SLA. Source: Chariots for Apollo, event table. */
				attribute :>> missionTime = 11824.6 [s];
				snapshot missionSystemAtCSMSep :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							attribute relativeVelocity :> ISQ::speed = 0.5 [m/s];
							attribute status: String = "Separated and maneuvering";
							perform CommandServiceModuleSystem::provideAttitudeControlThrust :>> provideAttitudeControlThrust;
						}
					}
				}
				snapshot crewAtCSMSep :> crew {
					perform Crew::executeTranspositionManeuver :>> executeTranspositionManeuver;
				}
			}
			snapshot atCSMLMDocking : MissionEventSnapshot {
				doc /* The CSM has turned around and is docking with the LM. Source: Chariots for Apollo, event table (first docking). */
				attribute :>> missionTime = 12243.1 [s];
				snapshot missionSystemAtDocking :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							part :>> commandModule {
								attribute dockingProbeStatus: String = "Capture latches engaged";
							}
							perform CommandServiceModuleSystem::mechanicallyLatchModules :>> mechanicallyLatchModules;
						}
						attribute status: String = "Soft docked";
					}
				}
				snapshot crewAtDocking :> crew {
					perform Crew::connectSpacecraft :>> connectSpacecraft;
				}
			}
			snapshot atExtractionComplete : MissionEventSnapshot {
				doc /* The docked CSM and LM have been extracted from the S-IVB stage. Source: Chariots for Apollo, event table (spacecraft ejection). */
				attribute :>> missionTime = 15419.1 [s];
				snapshot missionSystemAtExtraction :> apollo11MissionSystem {
					part :>> spacecraft {
						attribute status: String = "Docked stack extracted";
					}
				}
			}
		}
		
		then timeslice translunarCoast {
			doc /* This timeslice represents the coast to the Moon. */
			assert constraint { isDuring(apollo11Phases.tlc) }
			first atTLCStart then atSIVBSeparationManeuver;
			first atSIVBSeparationManeuver then atFirstMidCourseCorrection;
			snapshot atTLCStart : MissionEventSnapshot {
				doc /* State Activation: TransLunarCoastPhase begins. The time is 1 s after the extraction snapshot. */
				attribute :>> missionTime = 15420.1 [s];
				snapshot missionSystemAtTLC :> apollo11MissionSystem {
					part :>> spacecraft {
						attribute status: String = "Passive thermal control (barbecue roll) initiated";
						part :>> csm {
							perform CommandServiceModuleSystem::provideAttitudeControlThrust :>> provideAttitudeControlThrust;
						}
					}
				}
				snapshot crewAtTLC :> crew {
					perform Crew::monitorOnboardSystems :>> monitorOnboardSystems;
				}
			}
			snapshot atSIVBSeparationManeuver : MissionEventSnapshot {
				doc /* The CSM and LM stack makes a separation (evasive) maneuver away from the S-IVB stage. Source: Chariots for Apollo, event table (separation maneuver from S-IVB, 04:40:01.8). */
				attribute :>> missionTime = 16801.8 [s];
				snapshot missionSystemAtSIVBSeparationManeuver :> apollo11MissionSystem {
					attribute status: String = "Separation maneuver away from the S-IVB";
				}
			}
			snapshot atFirstMidCourseCorrection : MissionEventSnapshot {
				doc /* The first midcourse correction of the translunar coast. Source: Chariots for Apollo, event table (first midcourse correction, 26:44:58.7). */
				attribute :>> missionTime = 96298.7 [s];
				snapshot missionSystemAtFirstMidCourseCorrection :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							perform CommandServiceModuleSystem::executeCourseCorrectionBurn :>> executeCourseCorrectionBurn;
						}
					}
				}
			}
		}

		then timeslice lunarOrbitInsertion {
			doc /* This timeslice covers the maneuver to enter lunar orbit. */
			assert constraint { isDuring(apollo11Phases.loi) }
			first atLOI then atLOIComplete;
			first atLOIComplete then atLOI2;
			snapshot atLOI : MissionEventSnapshot {
				doc /* State Activation: LunarOrbitInsertionPhase begins with the LOI burn. Source: Saturn V Step-by-Step, lunar orbit insertion. */
				attribute :>> missionTime = 272990.4 [s];
				snapshot missionSystemAtLOI :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							part :>> serviceModule {
								attribute engineStatus: String = "Burning (SPS)";
								attribute fuelRemaining :> ISQ::mass = 18400 [kg];
							}
							perform CommandServiceModuleSystem::provideLunarOrbitInsertionThrust :>> provideLunarOrbitInsertionThrust;
							perform CommandServiceModuleSystem::controlLunarOrbitInsertionBurn :>> controlLunarOrbitInsertionBurn;
						}
					}
				}
			}
			snapshot atLOIComplete : MissionEventSnapshot {
				doc /* The LOI burn is complete and the spacecraft is in an elliptical lunar orbit. The time is the LOI start plus the 360 s burn length. */
				attribute :>> missionTime = 273350.4 [s];
				snapshot missionSystemAtLOIEnd :> apollo11MissionSystem {
					attribute status: String = "In elliptical lunar orbit";
					attribute orbitalParameters: String = "113km x 314km";
				}
			}
			snapshot atLOI2 : MissionEventSnapshot {
				doc /* The lunar orbit circularization burn (LOI-2). Source: Chariots for Apollo, event table (lunar orbit circularization, 80:11:36.8). */
				attribute :>> missionTime = 288696.8 [s];
				snapshot missionSystemAtLOI2 :> apollo11MissionSystem {
					attribute status: String = "Lunar orbit circularization burn";
				}
			}
		}

		then timeslice descentPreparation {
			doc /* This timeslice covers checking out and undocking the LM. */
			assert constraint { isDuring(apollo11Phases.lunarOpsDescentPrep) }
			first atDescentPrep then atLMUndocking;
			first atLMUndocking then atSeparationManeuver;
			first atSeparationManeuver then atDescentOrbitInsertion;
			snapshot atDescentPrep : MissionEventSnapshot {
				doc /* State Activation: LunarOrbitOperationsDescentPreparationPhase begins. No source event exists. The time is 300 s before the undocking snapshot. */
				attribute :>> missionTime = 360420 [s];
				snapshot missionSystemAtDescentPrep :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							attribute powerStatus: String = "Activated on internal batteries";
						}
					}
				}
				snapshot crewAtDescentPrep :> crew {
					perform Crew::performOrbitalSystemCheckouts :>> performOrbitalSystemCheckouts;
					perform Crew::prepareLanderForSeparation :>> prepareLanderForSeparation;
				}
			}
			snapshot atLMUndocking : MissionEventSnapshot {
				doc /* Separation Event: The LM undocks from the CSM. Source: Chariots for Apollo, event table. */
				attribute :>> missionTime = 360720 [s];
				snapshot missionSystemAtUndocking :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							perform LunarModuleSystem::separateLanderFromOrbiter :>> separateLanderFromOrbiter;
						}
					}
				}
			}
			snapshot atSeparationManeuver : MissionEventSnapshot {
				doc /* The CSM makes a separation maneuver away from the LM. Source: Chariots for Apollo, event table (separation maneuver from LM, 100:39:52.9). */
				attribute :>> missionTime = 362392.9 [s];
				snapshot missionSystemAtSeparationManeuver :> apollo11MissionSystem {
					attribute status: String = "CSM and LM separated by a separation maneuver";
				}
			}
			snapshot atDescentOrbitInsertion : MissionEventSnapshot {
				doc /* The descent orbit insertion maneuver, before powered descent initiation. Source: Chariots for Apollo, event table (descent orbit insertion, 101:36:14.0). */
				attribute :>> missionTime = 365774.0 [s];
				snapshot missionSystemAtDescentOrbitInsertion :> apollo11MissionSystem {
					attribute status: String = "Descent orbit insertion maneuver";
				}
			}
		}

		then timeslice poweredDescent {
			doc /* This timeslice covers the powered descent to the lunar surface. */
			assert constraint { isDuring(apollo11Phases.poweredDescent) }
			first atPDI then atLanding;
			snapshot atPDI : MissionEventSnapshot {
				doc /* State Activation: PoweredDescentPhase begins with Powered Descent Initiation. Source: Chariots for Apollo, event table. */
				attribute :>> missionTime = 369185.2 [s];
				snapshot missionSystemAtPDI :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							part :>> lunarModuleDescentStage {
								attribute engineStatus: String = "Burning";
								attribute throttleLevel :> ratio = 90['%'];
							}
							perform LunarModuleSystem::executeDescentBurn :>> executeDescentBurn;
						}
					}
				}
			}
			snapshot atLanding : MissionEventSnapshot {
				doc /* The Lunar Module 'Eagle' touches down in the Sea of Tranquility. Source: Chariots for Apollo, event table (lunar landing). */
				attribute :>> missionTime = 369939.9 [s];
				snapshot missionSystemAtLanding :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							part :>> lunarModuleDescentStage {
								attribute engineStatus: String = "Shutdown";
								attribute propellantRemaining :> ISQ::mass = 349.27 [kg] {
									doc /* 770 lbm at engine cutoff (674 lbm usable in the tanks, 96 lbm in the manifolds). About 45 s of firing time remained. Source: NASA SP-4029, LM descent stage propellant status (secondary, from the Apollo 11 Mission Report). */
								}
							}
						}
					}
				}
				snapshot crewAtLanding :> crew {
					perform Crew::manuallyPilotLander :>> manuallyPilotLander;
					perform Crew::performPostLandingCheck :>> performPostLandingCheck;
				}
			}
			
			attribute :>> softLandingAchieved = true;
		}

		then timeslice lunarSurfaceOps {
			doc /* This timeslice covers the activities on the lunar surface. */
			assert constraint { isDuring(apollo11Phases.lunarSurfaceOps) }
			first atEVAStart then atFirstStep;
			first atFirstStep then atEVAEnd;
			snapshot atEVAStart : MissionEventSnapshot {
				doc /* State Activation: LunarSurfaceOperationsPhase begins with the first EVA. Source: Chariots for Apollo, event table (egress). */
				attribute :>> missionTime = 392853 [s];
				snapshot missionSystemAtEVAStart :> apollo11MissionSystem {
					part :>> spaceSuits[2] {
						attribute oxygenRemaining :> ISQ::duration = 6.5 ['h'];
						attribute status: String = "Nominal";
						perform EVASystem::provideIndividualLifeSupport :>> provideIndividualLifeSupport;
					}
				}
				snapshot commanderAtEVAStart :> commander {
					perform Crew::conductSurfaceExploration :>> conductSurfaceExploration;
					perform Crew::gatherLunarSamples :>> gatherLunarSamples;
					perform Crew::deploySurfaceExperiments :>> deploySurfaceExperiments;
				}
				snapshot lunarModulePilotAtEVAStart :> lunarModulePilot {
					perform Crew::conductSurfaceExploration :>> conductSurfaceExploration;
					perform Crew::gatherLunarSamples :>> gatherLunarSamples;
					perform Crew::deploySurfaceExperiments :>> deploySurfaceExperiments;
				}
			}
			
			snapshot atFirstStep : MissionEventSnapshot {
				doc /* The commander makes the first step on the Moon. The time is derived. Source: Chariots for Apollo, appendix (first step on moon 10:56:15 p.m. EDT). Time = 10:56:15 p.m. EDT on 20 July minus the liftoff at 13:32 GMT (09:32 a.m. EDT) on 16 July = 109:24:15. The result is exact to about one second only, because the liftoff time in the source is given to the minute. */
				attribute :>> missionTime = 393855 [s];
				snapshot commanderAtFirstStep :> commander {
					perform Crew::conductSurfaceExploration :>> conductSurfaceExploration;
				}
			}

			attribute :>> instrumentsDeployed = true;
			
			snapshot atEVAEnd : MissionEventSnapshot {
				doc /* The EVA is complete and the crew are back inside the LM. Source: Chariots for Apollo, event table (ingress). */
				attribute :>> missionTime = 401953 [s];
				snapshot missionSystemAtEVAEnd :> apollo11MissionSystem {
					part :>> spaceSuits[2];
					part :>> spacecraft {
						part :>> lm {
							attribute samplesStowed: Boolean = true;
							attribute cabinPressure :> ISQ::pressure = 34 ['kPa'];
						}
					}
				}
				snapshot crewAtEVAEnd :> crew {
					perform Crew::completeExtravehicularActivity :>> completeExtravehicularActivity;
				}
			}
		}

		then timeslice ascentAndRendezvous {
			doc /* This timeslice covers returning to lunar orbit and docking with the CSM. */
			assert constraint { isDuring(apollo11Phases.lunarAscentRendezvous) }
			first atLunarLiftoff then atCoellipticSequenceInitiation;
			first atCoellipticSequenceInitiation then atConstantDifferentialHeight;
			first atConstantDifferentialHeight then atTerminalPhaseInitiation;
			first atTerminalPhaseInitiation then atLunarDocking;
			first atLunarDocking then atAscentStageJettison;
			snapshot atLunarLiftoff : MissionEventSnapshot {
				doc /* State Activation: LunarAscentRendezvousPhase begins with liftoff from the Moon. */
				attribute :>> missionTime = 447721 [s];
				snapshot missionSystemAtLunarLiftoff :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							perform LunarModuleSystem::executeAscentBurn :>> executeAscentBurn;
						}
					}
				}
			}
			snapshot atCoellipticSequenceInitiation : MissionEventSnapshot {
				doc /* The coelliptic sequence initiation (CSI) burn of the rendezvous. Source: Chariots for Apollo, event table (coelliptic sequence initiation, 125:19:36.0). */
				attribute :>> missionTime = 451176.0 [s];
				snapshot missionSystemAtCoellipticSequenceInitiation :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							perform LunarModuleSystem::executeRendezvousBurns :>> executeRendezvousBurns;
						}
					}
				}
			}
			snapshot atConstantDifferentialHeight : MissionEventSnapshot {
				doc /* The constant differential height (CDH) burn of the rendezvous. Source: Chariots for Apollo, event table (constant differential height maneuver, 126:17:49.6). */
				attribute :>> missionTime = 454669.6 [s];
				snapshot missionSystemAtConstantDifferentialHeight :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							perform LunarModuleSystem::executeRendezvousBurns :>> executeRendezvousBurns;
						}
					}
				}
			}
			snapshot atTerminalPhaseInitiation : MissionEventSnapshot {
				doc /* The terminal phase initiation (TPI) burn of the rendezvous. Source: Chariots for Apollo, event table (terminal phase initiation, 127:03:51.8). */
				attribute :>> missionTime = 457431.8 [s];
				snapshot missionSystemAtTerminalPhaseInitiation :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							perform LunarModuleSystem::executeRendezvousBurns :>> executeRendezvousBurns;
						}
					}
				}
			}
			snapshot atLunarDocking : MissionEventSnapshot {
				doc /* The LM Ascent Stage has completed rendezvous and docks with the CSM. Source: Chariots for Apollo, event table (docking). */
				attribute :>> missionTime = 460980 [s];
				snapshot missionSystemAtDocking :> apollo11MissionSystem {
					attribute status: String = "Docked in lunar orbit, preparing for crew transfer";
				}
				snapshot crewAtDocking :> crew {
					perform Crew::connectSpacecraft :>> connectSpacecraft;
					perform Crew::transferCrewAndMaterials :>> transferCrewAndMaterials;
				}
			}
			snapshot atAscentStageJettison : MissionEventSnapshot {
				doc /* The LM ascent stage is jettisoned after the crew transfer. Source: Chariots for Apollo, event table (ascent stage jettison, 130:09:31.2). */
				attribute :>> missionTime = 468571.2 [s];
				snapshot missionSystemAtAscentStageJettison :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> lm {
							perform LunarModuleSystem::discardAscentStage :>> discardAscentStage;
						}
					}
				}
			}
		}

		then timeslice transearthInjection {
			doc /* This timeslice covers the burn to leave lunar orbit. */
			assert constraint { isDuring(apollo11Phases.tei) }
			snapshot atTEI : MissionEventSnapshot {
				doc /* State Activation: TransEarthInjectionPhase begins with the TEI burn. Source: Chariots for Apollo, event table. */
				attribute :>> missionTime = 487422.3 [s];
				snapshot missionSystemAtTEI :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							perform CommandServiceModuleSystem::executeTransearthBurn :>> executeTransearthBurn;
						}
					}
				}
			}
		}
		
		then timeslice transearthCoast {
			doc /* This timeslice represents the coast back to Earth. */
			assert constraint { isDuring(apollo11Phases.tec) }
			first atTECStart then atSecondMidCourseCorrection;
			snapshot atTECStart : MissionEventSnapshot {
				doc /* State Activation: TransEarthCoastPhase begins. The time is the TEI start plus the 151 s burn length. */
				attribute :>> missionTime = 487573.3 [s];
				snapshot missionSystemAtTEC :> apollo11MissionSystem {
					part :>> spacecraft {
						attribute status: String = "Passive thermal control (barbecue roll) initiated";
					}
				}
			}
			snapshot atSecondMidCourseCorrection : MissionEventSnapshot {
				doc /* The second midcourse correction, on the way back to Earth. Source: Chariots for Apollo, event table (second midcourse correction, 150:29:57.4). */
				attribute :>> missionTime = 541797.4 [s];
				snapshot missionSystemAtSecondMidCourseCorrection :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							perform CommandServiceModuleSystem::executeCourseCorrectionBurn :>> executeCourseCorrectionBurn;
						}
					}
				}
			}
		}

		then timeslice reentryAndLanding {
			doc /* This timeslice covers the atmospheric entry and splashdown. */
			assert constraint { isDuring(apollo11Phases.reentryLanding) }
			first atCMSMSeparation then atReentry;
			first atReentry then atSplashdown;
			snapshot atCMSMSeparation : MissionEventSnapshot {
				doc /* Separation Event: The Command Module separates from the Service Module. Source: Chariots for Apollo, event table. */
				attribute :>> missionTime = 701352.7 [s];
				snapshot missionSystemAtCMSMSep :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							perform CommandServiceModuleSystem::separateReturnCapsule :>> separateReturnCapsule;
						}
					}
				}
			}
			snapshot atReentry : MissionEventSnapshot {
				doc /* State Activation: ReentryLandingPhase begins as the CM hits the atmosphere. Source: Chariots for Apollo, event table (entry interface). */
				attribute :>> missionTime = 702185.7 [s];
				snapshot missionSystemAtReentry :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							part :>> commandModule {
								attribute heatshieldTemp :> ISQ::thermodynamicTemperature = 3033.15 ['K'] {
									doc /* 5000 degF (2760 degC) entry heating figure of NASA overview material. It is not a measured value (secondary source). */
								}
								attribute gForce :> ISQ::acceleration = 6.5 [gn];
								part :>> guidanceComputer {
									perform GuidanceNavigationAndControlSystem::guideAtmosphericEntry :>> guideAtmosphericEntry;
								}
							}
						}
					}
				}
			}
			snapshot atSplashdown : MissionEventSnapshot {
				doc /* The Command Module 'Columbia' splashes down in the Pacific Ocean. Source: Chariots for Apollo, event table (landing) and appendix. */
				attribute :>> missionTime = 703115 [s];
				snapshot missionSystemAtSplashdown :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							perform CommandServiceModuleSystem::deployDecelerators :>> deployDecelerators;
							perform CommandServiceModuleSystem::performSplashdown :>> performSplashdown;
						}
					}
				}
			}
		}
		
		then timeslice recoveryAndQuarantine {
			doc /* This timeslice covers the recovery of the crew. */
			assert constraint { isDuring(apollo11Phases.recoveryQuarantine) }
			first atRecovery then atCrewAboardShip;
			first atCrewAboardShip then atRecoveryComplete;
			snapshot atRecovery : MissionEventSnapshot {
				doc /* State Activation: RecoveryQuarantinePhase begins with crew retrieval. No source gives the exact start. The time keeps the old gap after splashdown. */
				attribute :>> missionTime = 705720 [s];
				snapshot missionSystemAtRecovery :> apollo11MissionSystem {
					part :>> groundSegment {
						part :>> recoveryShip {
							perform RecoveryOperationsSystem::retrieveVehicleAndCrew :>> retrieveVehicleAndCrew;
						}
						part :>> mobileQuarantineFacility {
							perform QuarantineOperationsSystem::executeQuarantine :>> executeQuarantine;
						}
					}
				}
			}
			snapshot atCrewAboardShip : MissionEventSnapshot {
				doc /* The crew is aboard the recovery ship USS Hornet. Source: Chariots for Apollo, appendix (crew on board U.S.S. Hornet at 01:53 p.m. EDT) and recovery sequence (crew aboard Hornet 17:53 GMT, 24 July). Time = 17:53 GMT on 24 July minus the liftoff at 13:32 GMT on 16 July = 196:21. The time is exact to the minute only. */
				attribute :>> missionTime = 706860 [s];
				snapshot crewAtCrewAboardShip :> crew {
					attribute location: String = "Aboard USS Hornet";
				}
			}
			snapshot atRecoveryComplete : MissionEventSnapshot {
				doc /* The Command Module is hoisted aboard the recovery ship. Source: Chariots for Apollo, appendix (spacecraft aboard ship 03:50 p.m. EDT; splashdown 12:50 p.m. EDT). */
				attribute :>> missionTime = 713915 [s];
				snapshot missionSystemAtRecEnd :> apollo11MissionSystem {
					part :>> spacecraft {
						part :>> csm {
							part :>> commandModule {
								attribute status: String = "Secured on deck of USS Hornet";
							}
						}
					}
				}
			}
			
			attribute :>> crewReturnedSafely = true;
			attribute :>> requiredSamplesReturned = true;
		}
	}
}