//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package MissionVerificationPackage {
	
	private import CoSMAPackage::*;
	private import MissionSpecificationPackage::*;
	private import AnalysisPackage::*;
	private import VerificationCases::*;
	private import ISQ::*;
	private import SI::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;

	verification def CommunicationsUptimeVerification :> AnalysisVerification {
		doc /* This case checks the communications availability analysis of the Apollo 11 mission against the expected values of an independent calculation. The expected values use the two blackout durations of the analysis, which are postulated values. The expected result meets the limits of the requirement (uptime of at least 95 percent, no blackout of more than 10 minutes). The result is not history. */
		subject analysisUnderTest : CommunicationsAvailabilityAnalysis;
		in attribute expectedTotalBlackout :> ISQ::duration;
		in attribute expectedLongestBlackout :> ISQ::duration;
		in attribute durationTolerance :> ISQ::duration;
		in attribute expectedUptime : RatioValue;
		in attribute uptimeTolerance : RatioValue;
		return verdict : VerdictKind = PassIf(
			analysisUnderTest.totalBlackoutDuration <= expectedTotalBlackout + durationTolerance and
			analysisUnderTest.totalBlackoutDuration >= expectedTotalBlackout - durationTolerance and
			analysisUnderTest.longestBlackoutDuration <= expectedLongestBlackout + durationTolerance and
			analysisUnderTest.longestBlackoutDuration >= expectedLongestBlackout - durationTolerance and
			analysisUnderTest.communicationUptime <= expectedUptime + uptimeTolerance and
			analysisUnderTest.communicationUptime >= expectedUptime - uptimeTolerance );
	}

	verification 'vc-hlr-R004' : CommunicationsUptimeVerification {
		subject :>> analysisUnderTest = apollo11CommunicationsAvailabilityAnalysis;
		in attribute :>> expectedTotalBlackout = 480 [s];
		in attribute :>> expectedLongestBlackout = 300 [s];
		in attribute :>> durationTolerance = 1 [s];
		in attribute :>> expectedUptime = 99.931729 ['%'];
		in attribute :>> uptimeTolerance = 0.0001 ['%'];
		objective { verify apollo11MissionSpecification.'hlr-R004'; }
	}

	verification def LandingAccuracyVerification :> AnalysisVerification {
		doc /* This case checks the landing accuracy analysis of the Apollo 11 mission against the expected value of an independent calculation: the root sum square of the three position errors. The navigation error and the guidance dispersion of the analysis are postulated values. The expected deviation meets the limit of 1000 m of the requirement. The analysis has no touchdown speeds, so this case does not check the speed limits of the requirement. The result is not history. */
		subject analysisUnderTest : LandingAccuracyAnalysis;
		in attribute expectedDeviation :> ISQ::length;
		in attribute tolerance :> ISQ::length;
		return verdict : VerdictKind = PassIf(
			analysisUnderTest.landingZoneDeviation <= expectedDeviation + tolerance and
			analysisUnderTest.landingZoneDeviation >= expectedDeviation - tolerance );
	}

	verification 'vc-hlr-R002' : LandingAccuracyVerification {
		subject :>> analysisUnderTest = apollo11LandingAccuracyAnalysis;
		in attribute :>> expectedDeviation = 538.5 [m];
		in attribute :>> tolerance = 0.1 [m];
		objective { verify apollo11MissionSpecification.'hlr-R002'; }
	}

	verification def PowerReserveVerification :> AnalysisVerification {
		doc /* This case checks the power and energy analysis of the Apollo 11 mission against the expected values of an independent calculation. The load and generation values of the model are postulated values. The expected reserve of the CSM is 20 percent of the load. This is below the 25 percent of the requirement. The postulated values of the model thus do not meet the requirement. The case states this expected result. The result is not history. */
		subject analysisUnderTest : PowerEnergyPerPhaseAnalysis;
		in attribute expectedCsmReserveRatio : RatioValue;
		in attribute expectedLmReserveRatio : RatioValue;
		in attribute reserveTolerance : RatioValue;
		in attribute expectedLaunchVehicleEnergyMargin :> ISQ::energy;
		in attribute energyTolerance :> ISQ::energy;
		return verdict : VerdictKind = PassIf(
			analysisUnderTest.csmReserveRatio <= expectedCsmReserveRatio + reserveTolerance and
			analysisUnderTest.csmReserveRatio >= expectedCsmReserveRatio - reserveTolerance and
			analysisUnderTest.lmReserveRatio <= expectedLmReserveRatio + reserveTolerance and
			analysisUnderTest.lmReserveRatio >= expectedLmReserveRatio - reserveTolerance and
			analysisUnderTest.launchVehicleEnergyMargin <= expectedLaunchVehicleEnergyMargin + energyTolerance and
			analysisUnderTest.launchVehicleEnergyMargin >= expectedLaunchVehicleEnergyMargin - energyTolerance );
	}

	verification 'vc-hlr-R067' : PowerReserveVerification {
		subject :>> analysisUnderTest = apollo11PowerEnergyPerPhaseAnalysis;
		in attribute :>> expectedCsmReserveRatio = 20 ['%'];
		in attribute :>> expectedLmReserveRatio = 36.36 ['%'];
		in attribute :>> reserveTolerance = 0.05 ['%'];
		in attribute :>> expectedLaunchVehicleEnergyMargin = 98900000 [J];
		in attribute :>> energyTolerance = 10000 [J];
		objective { verify apollo11MissionSpecification.'hlr-R067'; }
	}

	verification def PhaseReliabilityVerification :> AnalysisVerification {
		doc /* This case checks the reliability analysis per phase of the Apollo 11 mission against the expected values of an independent calculation. The failure rates of the model are postulated values. The requirement has no number, so the case has no limit value. The result is not history. */
		subject analysisUnderTest : ReliabilityPerPhaseAnalysis;
		in attribute expectedMissionReliability : RatioValue;
		in attribute expectedTranslunarCoastReliability : RatioValue;
		in attribute tolerance : RatioValue;
		return verdict : VerdictKind = PassIf(
			analysisUnderTest.missionReliability <= expectedMissionReliability + tolerance and
			analysisUnderTest.missionReliability >= expectedMissionReliability - tolerance and
			analysisUnderTest.tlcReliability <= expectedTranslunarCoastReliability + tolerance and
			analysisUnderTest.tlcReliability >= expectedTranslunarCoastReliability - tolerance );
	}

	verification 'vc-hlr-R065' : PhaseReliabilityVerification {
		subject :>> analysisUnderTest = apollo11ReliabilityPerPhaseAnalysis;
		in attribute :>> expectedMissionReliability = 99.9142707 ['%'];
		in attribute :>> expectedTranslunarCoastReliability = 99.9749616 ['%'];
		in attribute :>> tolerance = 0.0001 ['%'];
		objective { verify apollo11MissionSpecification.'hlr-R065'; }
	}

	verification 'vc-hlr-R001' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R001'; }
	}

	verification 'vc-hlr-R003' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R003'; }
	}

	verification 'vc-hlr-R006' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R006'; }
	}

	verification 'vc-hlr-R007' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R007'; }
	}

	verification 'vc-hlr-R008' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R008'; }
	}

	verification 'vc-hlr-R009' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R009'; }
	}

	verification 'vc-hlr-R010' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R010'; }
	}

	verification 'vc-hlr-R026' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R026'; }
	}

	verification 'vc-hlr-R028' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R028'; }
	}

	verification 'vc-hlr-R030' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R030'; }
	}

	verification 'vc-hlr-R032' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R032'; }
	}

	verification 'vc-hlr-R033' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R033'; }
	}

	verification 'vc-hlr-R035' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R035'; }
	}

	verification 'vc-hlr-R036' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R036'; }
	}

	verification 'vc-hlr-R037' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R037'; }
	}

	verification 'vc-hlr-R038' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R038'; }
	}

	verification 'vc-hlr-R040' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R040'; }
	}

	verification 'vc-hlr-R045' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R045'; }
	}

	verification 'vc-hlr-R046' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R046'; }
	}

	verification 'vc-hlr-R047' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R047'; }
	}

	verification 'vc-hlr-R048' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R048'; }
	}

	verification 'vc-hlr-R049' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R049'; }
	}

	verification 'vc-hlr-R050' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R050'; }
	}

	verification 'vc-hlr-R052' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R052'; }
	}

	verification 'vc-hlr-R053' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R053'; }
	}

	verification 'vc-hlr-R054' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R054'; }
	}

	verification 'vc-hlr-R055' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R055'; }
	}

	verification 'vc-hlr-R057' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R057'; }
	}

	verification 'vc-hlr-R059' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R059'; }
	}

	verification 'vc-hlr-R060' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R060'; }
	}

	verification 'vc-hlr-R005' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R005'; }
	}

	verification 'vc-hlr-R011' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R011'; }
	}

	verification 'vc-hlr-R061' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R061'; }
	}

	verification 'vc-hlr-R062' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R062'; }
	}

	verification 'vc-hlr-R063' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R063'; }
	}

	verification 'vc-hlr-R064' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R064'; }
	}

	verification 'vc-hlr-R066' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R066'; }
	}

	verification 'vc-hlr-R068' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R068'; }
	}

	verification 'vc-hlr-R069' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R069'; }
	}

	verification 'vc-hlr-R070' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R070'; }
	}

	verification 'vc-hlr-R071' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R071'; }
	}

	verification 'vc-hlr-R072' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R072'; }
	}

	verification 'vc-hlr-R073' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R073'; }
	}

	verification 'vc-hlr-R074' : AnalysisVerification {
		objective { verify apollo11MissionSpecification.'hlr-R074'; }
	}

	verification 'vc-hlr-R075' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R075'; }
	}

	verification 'vc-hlr-R076' : DemonstrationVerification {
		objective { verify apollo11MissionSpecification.'hlr-R076'; }
	}

	verification 'vc-hlr-R077' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R077'; }
	}

	verification 'vc-hlr-R078' : TestVerification {
		objective { verify apollo11MissionSpecification.'hlr-R078'; }
	}

	verification 'vc-hlr-R079' : InspectionVerification {
		objective { verify apollo11MissionSpecification.'hlr-R079'; }
	}
}