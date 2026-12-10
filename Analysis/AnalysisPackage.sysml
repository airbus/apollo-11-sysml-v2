//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package AnalysisPackage {
	
	private import MissionPackage::*;
	private import CoSMAPackage::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import CoSMAPackage::*;
	private import CalculationsPackage::*;
	private import ISQ::*;
	private import SI::*;
	private import TechnicalComponentsPackage::*;
	private import TechnicalRequirementsPackage::*;
	private import Apollo11MissionExecutionPackage::*;
	
	analysis def SystemPowerAnalysis {
		doc /* Analysis to calculate the total power generation, load, and margin for a composite system by iterating over its parts. The constraint follows requirement HLR-R067. It needs a power margin of at least 25 % of the total load. The requirement names an energy reserve. This analysis has power data only, so the power margin is a substitute for it. */
		subject systemToAnalyze : System; 

		out totalPowerGenerated :> ISQ::power = rollupPowerGeneration(systemToAnalyze);
		out totalPowerLoad :> ISQ::power = rollupPowerConsumption(systemToAnalyze);
		out powerMargin :> ISQ::power = calculatePowerMargin(totalPowerGenerated, totalPowerLoad);

		assert constraint {
			powerMargin >= 0.25 * totalPowerLoad
		}
	}

	analysis Apollo11MissionSystemPowerAnalysis : SystemPowerAnalysis {
		doc /* Runs the power analysis on the Apollo 11 spacecraft. The calculations read only the direct parts of the subject. The direct parts of the spacecraft are the launch escape system, the CSM and the LM. They are power providers and consumers. The launch vehicle and the space suits have no power data.
			The sums add all providers and all consumers. The CSM fuel cells and the LM batteries are separate buses in the real flight. The margin is thus a total for the spacecraft, not for one bus. */

		subject :>> systemToAnalyze = apollo11MissionIndividual.apollo11MissionSystem.spacecraft;
	}
	
	analysis def SystemMassAnalysis {
		doc /* An analysis to track the total mass of the spacecraft throughout the mission (mass budget). */
		subject apollo11Mission : Apollo11Mission;

		in initialLaunchMass :> ISQ::mass;
		in propellantMassPerStage :> ISQ::mass[*];
		in jettisonedComponentMass :> ISQ::mass[*];
		out massAfterBurn :> ISQ::mass = calculateMassBudgetStep(initialLaunchMass, NumericalFunctions::sum(propellantMassPerStage), NumericalFunctions::sum(jettisonedComponentMass));
	}
	
	analysis Apollo11MissionSuccessAnalysis {
		doc /* A top-level analysis to evaluate whether the primary mission objectives were met. The subject is the Apollo 11 mission individual. The four input values are set by hand in time slices of the individual. They are not derived from measured data. */
		subject apollo11Mission : Apollo11MissionIndividual = apollo11MissionIndividual;

		out overallMissionSuccess : ScalarValues::Boolean = evaluateMissionSuccess(apollo11Mission.crewReturnedSafely, apollo11Mission.softLandingAchieved, apollo11Mission.requiredSamplesReturned, apollo11Mission.instrumentsDeployed);
		
		assert constraint {
			overallMissionSuccess = true;
		}		
	}	
	
	analysis def MissionReliabilityAnalysis {
		doc /* An analysis to predict the probability of mission success based on the reliability of the components of a mission. */
		subject mission : Mission;
	}
	
	analysis Apollo11LifecycleReliabilityAnalysis : MissionReliabilityAnalysis {
		doc /* An analysis to predict the probability of mission success based on the reliability of critical components over time. The CM and the SM work for the planned mission duration. The LM works from the descent preparation to the lunar docking. The time comes from the execution timeline. The mission reliability is the product of the three values (series model). The failure rates are postulated values. */
		subject :>> mission : Apollo11Mission = apollo11MissionIndividual;

		out cmReliability : RatioValue = calculateReliability(
			mission.apollo11MissionSystem.spacecraft.csm.commandModule.failureRate,
			mission.plannedDuration
		);
		out smReliability : RatioValue = calculateReliability(
			mission.apollo11MissionSystem.spacecraft.csm.serviceModule.failureRate,
			mission.plannedDuration
		);
		out lmDutyTime :> ISQ::duration =
			apollo11MissionIndividual.ascentAndRendezvous.atLunarDocking.missionTime -
			apollo11MissionIndividual.descentPreparation.atDescentPrep.missionTime;
		out lmReliability : RatioValue = calculateReliability(
			mission.apollo11MissionSystem.spacecraft.lm.failureRate,
			lmDutyTime
		);
		out missionReliability : RatioValue = cmReliability * smReliability * lmReliability;

		requirement reliabilityRequirement : MissionSystemReliability {
			attribute :>> actualSystemReliability = missionReliability;
		}

		assert constraint {
			missionReliability >= reliabilityRequirement.minRequiredReliability
		}
	}	
	
	analysis def MissionCostAnalysis {
		doc /* A budgetary analysis to determine the total financial cost of a mission. */
		subject mission : Mission;

		out totalMissionCost :> currency = sumCosts(mission.researchAndDevelopmentCost, mission.manufacturingCost, mission.operationsCost, mission.personnelCost);

	}
	
	analysis Apollo11MissionCostAnalysis : MissionCostAnalysis {
		subject :>> mission = apollo11MissionIndividual;
	} 
	
	analysis Apollo11MissionDeltaVBudgetAnalysis {
		doc /* Performs a delta-v budget analysis for the Apollo 11 mission. It checks that the propulsive capability of the hardware can meet the demand of each burn. Each burn has its own calculation with the real mass at that burn.
			Assumptions:
			The stage masses include the propellant. A burn uses all propellant that the calculation names.
			The model has only a vacuum specific impulse for each engine. The calculations use it for the complete burn. For the S-IC, which burns in the atmosphere, this value is too high.
			The calculations do not include gravity loss, drag loss or steering loss. The ascent requirement of 9400 m/s includes them. The ascent capability is thus too high.
			The launch escape system is on the stack during the S-IC burn. It is not on the stack for the S-II burn. In the real flight the crew jettisons it about 35 s after S-II ignition.
			The instrument unit stays on the S-IVB for both S-IVB burns.
			The S-IVB first burn (orbit insertion) uses 57,252 lb of LOX and 11,900 lb of fuel. Source: Saturn V Step-by-Step, S-IVB cutoff at +11m 39.6s. The TLI burn uses the remaining S-IVB propellant.
			The LOI and TEI burns each use the full service module propellant. The two burns share this propellant in the real flight. Each margin is thus an upper limit for one burn alone.
			The LM descent burn carries the ascent stage. The LM ascent burn carries no payload. */
		
		subject apollo11Mission : Apollo11Mission = apollo11MissionIndividual;
		
		launchVehicle : SaturnV = apollo11Mission.apollo11MissionSystem.launchVehicle;
		spacecraft : ApolloSpacecraft = apollo11Mission.apollo11MissionSystem.spacecraft;
		
		sic : 'S-IC' = launchVehicle.stage1;
		sii : 'S-II' = launchVehicle.stage2;
		sivb : 'S-IVB' = launchVehicle.stage3;
		iu = launchVehicle.instrumentUnit;
		les = spacecraft.launchEscapeSystem;
		sla = spacecraft.spacecraftLMAdapter;
		cm = spacecraft.commandServiceModule.commandModule;
		sm = spacecraft.commandServiceModule.serviceModule;
		lm : ApolloLunarModule = spacecraft.lunarModule;
		lmds = lm.lunarModuleDescentStage;
		lmas = lm.lunarModuleAscentStage;

		// Everything above each burning stage
		fullStack = (sii, sivb, iu, les, sla, sm, cm, lm);
		secondStageStack = (sivb, iu, sla, sm, cm, lm);
		tliStack = (iu, sla, sm, cm, lm);
		loiStack = (cm, lm);
		teiStack = (cm);
		lmDescentStack = (lmas);
		noPayload = ();
		
		// S-IVB propellant for the first burn (orbit insertion): 57,252 lb LOX and 11,900 lb fuel
		attribute sivbFirstBurnPropellant :> ISQ::mass = (57252 + 11900) * 0.45359237 ['kg'];
		attribute sivbTliPropellant :> ISQ::mass = sivb.propellantMass - sivbFirstBurnPropellant;
		
		// Calculate delta-v capability for each burn
		dv_stage1 = calculateLaunchStageDeltaV(sic, fullStack, sic.propellantMass, sic.propellantMass);
		dv_stage2 = calculateLaunchStageDeltaV(sii, secondStageStack, sii.propellantMass, sii.propellantMass);
		dvStage3Ascent = calculateLaunchStageDeltaV(sivb, tliStack, sivb.propellantMass, sivbFirstBurnPropellant);
		dv_stage3_tli = calculateLaunchStageDeltaV(sivb, tliStack, sivbTliPropellant, sivbTliPropellant);
		
		dvLoi = calculateSpacecraftBurnDeltaV(sm, loiStack);
		dvTei = calculateSpacecraftBurnDeltaV(sm, teiStack);
		dv_lm_descent = calculateSpacecraftBurnDeltaV(lmds, lmDescentStack);
		dv_lm_ascent = calculateSpacecraftBurnDeltaV(lmas, noPayload);
		
		// Required delta-v for phases
		dv_required_tli = calculateTliDeltaV(3.986E14 ['m³⋅s⁻²'], 6563 ['km'], 384400 ['km']);
		dv_required_loi = calculateLoiDeltaV(1000 ['m⋅s⁻¹'], 4.9E12 ['m³⋅s⁻²'], 1839 ['km']); // The approach speed of 1000 m/s is a postulated placeholder, no source
		dv_required_leo = 9400 ['m⋅s⁻¹'];
		dv_required_landing = 2100 ['m⋅s⁻¹']; // Postulated placeholder, no source
		dv_required_ascent = 1850 ['m⋅s⁻¹']; // Requirement CLR-R115
		dv_required_tei = 1000 ['m⋅s⁻¹']; // Postulated placeholder, no source

		// S-IC, S-II and the first S-IVB burn together provide the velocity to orbit.
		ascentCapability = dv_stage1 + dv_stage2 + dvStage3Ascent;
		ascentMargin = ascentCapability - dv_required_leo;
		
		// The S-IVB performs the TLI burn with the propellant that remains after the first burn.
		tliMargin = dv_stage3_tli - dv_required_tli;
		
		// The service module performs LOI and TEI. Each burn has its own margin.
		loiMargin = dvLoi - dv_required_loi;
		teiMargin = dvTei - dv_required_tei;
		
		// LM Descent Stage must have enough delta-v to land
		landingMargin = dv_lm_descent - dv_required_landing;
		
		// LM Ascent Stage must have enough delta-v to reach orbit
		ascentMargin_lunar = dv_lm_ascent - dv_required_ascent;

		// The mission is feasible if all margins are positive.
		assert constraint { 
			ascentMargin > 0 ['m⋅s⁻¹'] and
			tliMargin > 0 ['m⋅s⁻¹'] and
			loiMargin > 0 ['m⋅s⁻¹'] and
			teiMargin > 0 ['m⋅s⁻¹'] and
			landingMargin > 0 ['m⋅s⁻¹'] and
			ascentMargin_lunar > 0 ['m⋅s⁻¹']
		}
	}
}