//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package FunctionVerificationPackage {
	
	private import CoSMAPackage::*;
	private import FunctionSpecificationPackage::*;
	private import VerificationCases::*;
	private import SI::*;

	verification 'vc-flr-R001' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R001'; }
	}

	verification 'vc-flr-R002' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R002'; }
	}

	verification 'vc-flr-R003' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R003'; }
	}

	verification 'vc-flr-R004' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R004'; }
	}

	verification def FirstStageIgnitionSequenceVerification :> DemonstrationVerification {
		doc /* This case checks the end of the countdown and the ignition of the first stage. The sequencer sends the ignition command to the S-IC. Then it sends the release command at liftoff. The S-IC enters the states IgnitionSequence and Mainstage in this order, and its engine is on. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: ignition command at GET -8.9 s (state doc of the sequencer) and liftoff at GET 0 s (snapshot atT0 of the execution package). The case covers only the last 8.9 s of the countdown, because the model has no pre-launch checks. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedSequencerIgnitionClock :> ISQ::time;
		in attribute observedSequencerReleaseClock :> ISQ::time;
		in attribute observedStage1IgnitionClock :> ISQ::time;
		in attribute observedStage1MainstageClock :> ISQ::time;
		in attribute observedStage1EngineOn : ScalarValues::Boolean;
		attribute expectedIgnitionClock :> ISQ::time = 0 [s];
		attribute expectedReleaseClock :> ISQ::time = 8.9 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedSequencerIgnitionClock <= expectedIgnitionClock + clockTolerance and
			observedSequencerIgnitionClock >= expectedIgnitionClock - clockTolerance and
			observedStage1IgnitionClock <= expectedIgnitionClock + clockTolerance and
			observedStage1IgnitionClock >= expectedIgnitionClock - clockTolerance and
			observedSequencerReleaseClock <= expectedReleaseClock + clockTolerance and
			observedSequencerReleaseClock >= expectedReleaseClock - clockTolerance and
			observedStage1MainstageClock <= expectedReleaseClock + clockTolerance and
			observedStage1MainstageClock >= expectedReleaseClock - clockTolerance and
			observedStage1IgnitionClock < observedStage1MainstageClock and
			observedStage1EngineOn == true );
	}

	verification 'vc-flr-R005' : FirstStageIgnitionSequenceVerification {
		subject :>> launchAssembly;
		in attribute :>> observedSequencerIgnitionClock = 0 [s];
		in attribute :>> observedSequencerReleaseClock = 8.9 [s];
		in attribute :>> observedStage1IgnitionClock = 0 [s];
		in attribute :>> observedStage1MainstageClock = 8.9 [s];
		in attribute :>> observedStage1EngineOn = true;
		objective { verify performLunarMissionSpecification.'flr-R005'; verify performLunarMissionSpecification.'flr-R007'; }
	}

	verification 'vc-flr-R006' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R006'; }
	}

	verification 'vc-flr-R008' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R008'; }
	}

	verification def SecondStageIgnitionVerification :> DemonstrationVerification {
		doc /* This case checks that the second stage ignites after the separation of the first stage. The S-IC must enter the state Separated before the S-II enters the state Mainstage. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: separation command at GET 162.3 s (state doc of the sequencer, Saturn V Step-by-Step) and S-II ignition at GET 163.0 s (snapshot atSIIIgnition of the execution package). The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedStage1SeparatedClock :> ISQ::time;
		in attribute observedStage2MainstageClock :> ISQ::time;
		attribute expectedStage1SeparationClock :> ISQ::time = 171.2 [s];
		attribute expectedStage2IgnitionClock :> ISQ::time = 171.9 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedStage1SeparatedClock <= expectedStage1SeparationClock + clockTolerance and
			observedStage1SeparatedClock >= expectedStage1SeparationClock - clockTolerance and
			observedStage2MainstageClock <= expectedStage2IgnitionClock + clockTolerance and
			observedStage2MainstageClock >= expectedStage2IgnitionClock - clockTolerance and
			observedStage1SeparatedClock < observedStage2MainstageClock );
	}

	verification 'vc-flr-R009' : SecondStageIgnitionVerification {
		subject :>> launchAssembly;
		in attribute :>> observedStage1SeparatedClock = 171.2 [s];
		in attribute :>> observedStage2MainstageClock = 171.9 [s];
		objective { verify performLunarMissionSpecification.'flr-R009'; }
	}

	verification 'vc-flr-R010' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R010'; }
	}

	verification def ThirdStageBurnVerification :> DemonstrationVerification {
		doc /* This case checks the first burn of the third stage. The S-IVB must enter the state FirstBurn with the engine on. It must enter the state Coast after the cutoff command, with the engine off and no thrust. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: ignition command at GET 552.2 s (state doc of the sequencer, Chariots for Apollo) and cutoff at GET 699.3 s (snapshot atParkingOrbitInsertion of the execution package). The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedFirstBurnClock :> ISQ::time;
		in attribute observedCoastClock :> ISQ::time;
		in attribute observedEngineOnAtFirstBurn : ScalarValues::Boolean;
		in attribute observedEngineOnAtCoast : ScalarValues::Boolean;
		in attribute observedThrustAtCoast :> ISQ::force;
		attribute expectedFirstBurnClock :> ISQ::time = 561.1 [s];
		attribute expectedCoastClock :> ISQ::time = 708.2 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedFirstBurnClock <= expectedFirstBurnClock + clockTolerance and
			observedFirstBurnClock >= expectedFirstBurnClock - clockTolerance and
			observedCoastClock <= expectedCoastClock + clockTolerance and
			observedCoastClock >= expectedCoastClock - clockTolerance and
			observedFirstBurnClock < observedCoastClock and
			observedEngineOnAtFirstBurn == true and
			observedEngineOnAtCoast == false and
			observedThrustAtCoast == 0 [N] );
	}

	verification 'vc-flr-R011' : ThirdStageBurnVerification {
		subject :>> launchAssembly;
		in attribute :>> observedFirstBurnClock = 561.1 [s];
		in attribute :>> observedCoastClock = 708.2 [s];
		in attribute :>> observedEngineOnAtFirstBurn = true;
		in attribute :>> observedEngineOnAtCoast = false;
		in attribute :>> observedThrustAtCoast = 0 [N];
		objective { verify performLunarMissionSpecification.'flr-R011'; verify performLunarMissionSpecification.'flr-R012'; }
	}

	verification 'vc-flr-R013' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R013'; }
	}

	verification def StageSeparationCommandVerification :> DemonstrationVerification {
		doc /* This case checks the separation of the spent stages. The sequencer sends the separation command at a fixed point of the ascent profile. The stage must enter the state OutboardCutoff before it enters the state Separated. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events. The S-IC outboard cutoff is at GET 161.7 s and the S-II outboard cutoff is at GET 548.3 s (state docs of the sequencer, Chariots for Apollo). The first separation command is at GET 162.3 s (state doc, Saturn V Step-by-Step). The second separation command is at GET 549 s (snapshot atSIISeparation of the execution package). The model has no interstage. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedStage1CutoffClock :> ISQ::time;
		in attribute observedFirstStagingClock :> ISQ::time;
		in attribute observedStage1Separated : ScalarValues::Boolean;
		in attribute observedStage2CutoffClock :> ISQ::time;
		in attribute observedSecondStagingClock :> ISQ::time;
		in attribute observedStage2Separated : ScalarValues::Boolean;
		attribute expectedStage1CutoffClock :> ISQ::time = 170.6 [s];
		attribute expectedFirstStagingClock :> ISQ::time = 171.2 [s];
		attribute expectedStage2CutoffClock :> ISQ::time = 557.2 [s];
		attribute expectedSecondStagingClock :> ISQ::time = 557.9 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedStage1CutoffClock <= expectedStage1CutoffClock + clockTolerance and
			observedStage1CutoffClock >= expectedStage1CutoffClock - clockTolerance and
			observedFirstStagingClock <= expectedFirstStagingClock + clockTolerance and
			observedFirstStagingClock >= expectedFirstStagingClock - clockTolerance and
			observedStage2CutoffClock <= expectedStage2CutoffClock + clockTolerance and
			observedStage2CutoffClock >= expectedStage2CutoffClock - clockTolerance and
			observedSecondStagingClock <= expectedSecondStagingClock + clockTolerance and
			observedSecondStagingClock >= expectedSecondStagingClock - clockTolerance and
			observedStage1CutoffClock < observedFirstStagingClock and
			observedStage2CutoffClock < observedSecondStagingClock and
			observedStage1Separated == true and
			observedStage2Separated == true );
	}

	verification 'vc-flr-R014' : StageSeparationCommandVerification {
		subject :>> launchAssembly;
		in attribute :>> observedStage1CutoffClock = 170.6 [s];
		in attribute :>> observedFirstStagingClock = 171.2 [s];
		in attribute :>> observedStage1Separated = true;
		in attribute :>> observedStage2CutoffClock = 557.2 [s];
		in attribute :>> observedSecondStagingClock = 557.9 [s];
		in attribute :>> observedStage2Separated = true;
		objective { verify performLunarMissionSpecification.'flr-R014'; verify performLunarMissionSpecification.'flr-R128'; }
	}

	verification 'vc-flr-R015' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R015'; }
	}

	verification 'vc-flr-R016' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R016'; }
	}

	verification 'vc-flr-R017' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R017'; }
	}

	verification 'vc-flr-R018' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R018'; }
	}

	verification def TranslunarInjectionBurnVerification :> DemonstrationVerification {
		doc /* This case checks the translunar injection burn of the third stage. The S-IVB must go through the states RestartPrep, Chilldown and Ullage before it enters the state TLIBurn with the engine on. It must enter the state Safed at the cutoff. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events. Restart preparation is at GET 9278.2 s, chilldown is at GET 9527.2 s and ullage ignition is at GET 9774.5 s (state docs of the sequencer, Saturn V Step-by-Step). TLI ignition is at GET 9856.2 s (snapshot atTLI of the execution package). TLI cutoff is at GET 10203.1 s (snapshot atTLIComplete of the execution package). The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedRestartPrepClock :> ISQ::time;
		in attribute observedChilldownClock :> ISQ::time;
		in attribute observedUllageClock :> ISQ::time;
		in attribute observedTLIBurnClock :> ISQ::time;
		in attribute observedSafedClock :> ISQ::time;
		in attribute observedEngineOnAtTLIBurn : ScalarValues::Boolean;
		attribute expectedRestartPrepClock :> ISQ::time = 9287.1 [s];
		attribute expectedChilldownClock :> ISQ::time = 9536.1 [s];
		attribute expectedUllageClock :> ISQ::time = 9783.4 [s];
		attribute expectedTLIBurnClock :> ISQ::time = 9865.1 [s];
		attribute expectedSafedClock :> ISQ::time = 10212.0 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedRestartPrepClock <= expectedRestartPrepClock + clockTolerance and
			observedRestartPrepClock >= expectedRestartPrepClock - clockTolerance and
			observedChilldownClock <= expectedChilldownClock + clockTolerance and
			observedChilldownClock >= expectedChilldownClock - clockTolerance and
			observedUllageClock <= expectedUllageClock + clockTolerance and
			observedUllageClock >= expectedUllageClock - clockTolerance and
			observedTLIBurnClock <= expectedTLIBurnClock + clockTolerance and
			observedTLIBurnClock >= expectedTLIBurnClock - clockTolerance and
			observedSafedClock <= expectedSafedClock + clockTolerance and
			observedSafedClock >= expectedSafedClock - clockTolerance and
			observedRestartPrepClock < observedChilldownClock and
			observedChilldownClock < observedUllageClock and
			observedUllageClock < observedTLIBurnClock and
			observedTLIBurnClock < observedSafedClock and
			observedEngineOnAtTLIBurn == true );
	}

	verification 'vc-flr-R019' : TranslunarInjectionBurnVerification {
		subject :>> launchAssembly;
		in attribute :>> observedRestartPrepClock = 9287.1 [s];
		in attribute :>> observedChilldownClock = 9536.1 [s];
		in attribute :>> observedUllageClock = 9783.4 [s];
		in attribute :>> observedTLIBurnClock = 9865.1 [s];
		in attribute :>> observedSafedClock = 10212.0 [s];
		in attribute :>> observedEngineOnAtTLIBurn = true;
		objective { verify performLunarMissionSpecification.'flr-R019'; }
	}

	verification 'vc-flr-R020' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R020'; }
	}

	verification def TranspositionDockingVerification :> DemonstrationVerification {
		doc /* This case checks the transposition, the docking and the extraction after the translunar injection. The Command and Service Module must enter the states Separated, Docked and Extracted in this order. The time between separation and docking is the transposition time. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: CSM separation at GET 11824.6 s, docking at GET 12243.1 s and extraction at GET 15419.1 s (snapshots atCSMSeparation, atCSMLMDocking and atExtractionComplete of the execution package). The expected transposition time is 418.5 s, the difference of the first two values. The model has no thrusters and no relative motion. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedSeparatedClock :> ISQ::time;
		in attribute observedDockedClock :> ISQ::time;
		in attribute observedExtractedClock :> ISQ::time;
		in attribute observedSeparated : ScalarValues::Boolean;
		in attribute observedDocked : ScalarValues::Boolean;
		in attribute observedExtracted : ScalarValues::Boolean;
		attribute expectedSeparatedClock :> ISQ::time = 11833.5 [s];
		attribute expectedDockedClock :> ISQ::time = 12252.0 [s];
		attribute expectedExtractedClock :> ISQ::time = 15428.0 [s];
		attribute expectedTranspositionTime :> ISQ::time = 418.5 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedSeparatedClock <= expectedSeparatedClock + clockTolerance and
			observedSeparatedClock >= expectedSeparatedClock - clockTolerance and
			observedDockedClock <= expectedDockedClock + clockTolerance and
			observedDockedClock >= expectedDockedClock - clockTolerance and
			observedExtractedClock <= expectedExtractedClock + clockTolerance and
			observedExtractedClock >= expectedExtractedClock - clockTolerance and
			(observedDockedClock - observedSeparatedClock) <= expectedTranspositionTime + clockTolerance and
			(observedDockedClock - observedSeparatedClock) >= expectedTranspositionTime - clockTolerance and
			observedSeparatedClock < observedDockedClock and
			observedDockedClock < observedExtractedClock and
			observedSeparated == true and
			observedDocked == true and
			observedExtracted == true );
	}

	verification 'vc-flr-R021' : TranspositionDockingVerification {
		subject :>> launchAssembly;
		in attribute :>> observedSeparatedClock = 11833.5 [s];
		in attribute :>> observedDockedClock = 12252.0 [s];
		in attribute :>> observedExtractedClock = 15428.0 [s];
		in attribute :>> observedSeparated = true;
		in attribute :>> observedDocked = true;
		in attribute :>> observedExtracted = true;
		objective { verify performLunarMissionSpecification.'flr-R021'; verify performLunarMissionSpecification.'flr-R022'; verify performLunarMissionSpecification.'flr-R023'; verify performLunarMissionSpecification.'flr-R118'; }
	}

	verification 'vc-flr-R024' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R024'; }
	}

	verification 'vc-flr-R025' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R025'; }
	}

	verification 'vc-flr-R026' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R026'; }
	}

	verification 'vc-flr-R027' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R027'; }
	}

	verification 'vc-flr-R028' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R028'; }
	}

	verification 'vc-flr-R029' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R029'; }
	}

	verification 'vc-flr-R030' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R030'; }
	}

	verification 'vc-flr-R031' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R031'; }
	}

	verification 'vc-flr-R032' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R032'; }
	}

	verification 'vc-flr-R033' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R033'; }
	}

	verification 'vc-flr-R034' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R034'; }
	}

	verification 'vc-flr-R035' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R035'; }
	}

	verification 'vc-flr-R036' : InspectionVerification {
		objective { verify performLunarMissionSpecification.'flr-R036'; }
	}

	verification 'vc-flr-R037' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R037'; }
	}

	verification 'vc-flr-R038' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R038'; }
	}

	verification 'vc-flr-R039' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R039'; }
	}

	verification 'vc-flr-R040' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R040'; }
	}

	verification 'vc-flr-R041' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R041'; }
	}

	verification 'vc-flr-R042' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R042'; }
	}

	verification 'vc-flr-R043' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R043'; }
	}

	verification 'vc-flr-R044' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R044'; }
	}

	verification 'vc-flr-R045' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R045'; }
	}

	verification 'vc-flr-R046' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R046'; }
	}

	verification 'vc-flr-R047' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R047'; }
	}

	verification 'vc-flr-R048' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R048'; }
	}

	verification 'vc-flr-R049' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R049'; }
	}

	verification 'vc-flr-R050' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R050'; }
	}

	verification 'vc-flr-R051' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R051'; }
	}

	verification 'vc-flr-R052' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R052'; }
	}

	verification 'vc-flr-R053' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R053'; }
	}

	verification 'vc-flr-R054' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R054'; }
	}

	verification 'vc-flr-R055' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R055'; }
	}

	verification 'vc-flr-R056' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R056'; }
	}

	verification 'vc-flr-R057' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R057'; }
	}

	verification 'vc-flr-R058' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R058'; }
	}

	verification 'vc-flr-R059' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R059'; }
	}

	verification 'vc-flr-R060' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R060'; }
	}

	verification 'vc-flr-R061' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R061'; }
	}

	verification 'vc-flr-R062' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R062'; }
	}

	verification 'vc-flr-R063' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R063'; }
	}

	verification 'vc-flr-R064' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R064'; }
	}

	verification 'vc-flr-R065' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R065'; }
	}

	verification 'vc-flr-R066' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R066'; }
	}

	verification 'vc-flr-R067' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R067'; }
	}

	verification 'vc-flr-R068' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R068'; }
	}

	verification 'vc-flr-R069' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R069'; }
	}

	verification 'vc-flr-R070' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R070'; }
	}

	verification 'vc-flr-R071' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R071'; }
	}

	verification 'vc-flr-R072' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R072'; }
	}

	verification 'vc-flr-R073' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R073'; }
	}

	verification 'vc-flr-R074' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R074'; }
	}

	verification 'vc-flr-R075' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R075'; }
	}

	verification 'vc-flr-R076' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R076'; }
	}

	verification 'vc-flr-R077' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R077'; }
	}

	verification 'vc-flr-R078' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R078'; }
	}

	verification 'vc-flr-R079' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R079'; }
	}

	verification 'vc-flr-R080' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R080'; }
	}

	verification 'vc-flr-R081' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R081'; }
	}

	verification 'vc-flr-R082' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R082'; }
	}

	verification 'vc-flr-R083' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R083'; }
	}

	verification 'vc-flr-R084' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R084'; }
	}

	verification 'vc-flr-R085' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R085'; }
	}

	verification 'vc-flr-R086' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R086'; }
	}

	verification 'vc-flr-R087' : InspectionVerification {
		objective { verify performLunarMissionSpecification.'flr-R087'; }
	}

	verification 'vc-flr-R088' : InspectionVerification {
		objective { verify performLunarMissionSpecification.'flr-R088'; }
	}

	verification 'vc-flr-R089' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R089'; }
	}

	verification 'vc-flr-R090' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R090'; }
	}

	verification 'vc-flr-R091' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R091'; }
	}

	verification 'vc-flr-R092' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R092'; }
	}

	verification 'vc-flr-R093' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R093'; }
	}

	verification 'vc-flr-R094' : InspectionVerification {
		objective { verify performLunarMissionSpecification.'flr-R094'; }
	}

	verification 'vc-flr-R098' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R098'; }
	}

	verification 'vc-flr-R101' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R101'; }
	}

	verification 'vc-flr-R102' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R102'; }
	}

	verification 'vc-flr-R103' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R103'; }
	}

	verification 'vc-flr-R104' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R104'; }
	}

	verification 'vc-flr-R105' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R105'; }
	}

	verification 'vc-flr-R106' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R106'; }
	}

	verification 'vc-flr-R107' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R107'; }
	}

	verification 'vc-flr-R108' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R108'; }
	}

	verification 'vc-flr-R109' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R109'; }
	}

	verification 'vc-flr-R110' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R110'; }
	}

	verification 'vc-flr-R111' : InspectionVerification {
		objective { verify performLunarMissionSpecification.'flr-R111'; }
	}

	verification 'vc-flr-R112' : InspectionVerification {
		objective { verify performLunarMissionSpecification.'flr-R112'; }
	}

	verification def TowerJettisonVerification :> DemonstrationVerification {
		doc /* This case checks the jettison of the launch escape tower. The sequencer sends the jettison command after the ignition of the second stage. The launch escape system must enter the state Jettisoned at the same clock. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected value is the clock value of the event: tower jettison at GET 197.9 s (snapshot atLaunchEscapeTowerJettison of the execution package, state doc of the sequencer). The model has no crew behavior: the sequencer sends the command in place of the crew. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. */
		subject launchAssembly : TechnicalBehaviorPackage::LaunchToTLIAssembly;
		in attribute observedStage2MainstageClock :> ISQ::time;
		in attribute observedSequencerJettisonClock :> ISQ::time;
		in attribute observedJettisonedClock :> ISQ::time;
		in attribute observedTowerJettisoned : ScalarValues::Boolean;
		attribute expectedTowerJettisonClock :> ISQ::time = 206.8 [s];
		attribute clockTolerance :> ISQ::time = 0.1 [s];
		return verdict : VerdictKind = PassIf(
			observedSequencerJettisonClock <= expectedTowerJettisonClock + clockTolerance and
			observedSequencerJettisonClock >= expectedTowerJettisonClock - clockTolerance and
			observedJettisonedClock <= expectedTowerJettisonClock + clockTolerance and
			observedJettisonedClock >= expectedTowerJettisonClock - clockTolerance and
			observedStage2MainstageClock < observedSequencerJettisonClock and
			observedTowerJettisoned == true );
	}

	verification 'vc-flr-R113' : TowerJettisonVerification {
		subject :>> launchAssembly;
		in attribute :>> observedStage2MainstageClock = 171.9 [s];
		in attribute :>> observedSequencerJettisonClock = 206.8 [s];
		in attribute :>> observedJettisonedClock = 206.8 [s];
		in attribute :>> observedTowerJettisoned = true;
		objective { verify performLunarMissionSpecification.'flr-R113'; }
	}

	verification 'vc-flr-R114' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R114'; }
	}

	verification 'vc-flr-R115' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R115'; }
	}

	verification 'vc-flr-R116' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R116'; }
	}

	verification 'vc-flr-R117' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R117'; }
	}

	verification 'vc-flr-R119' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R119'; }
	}

	verification 'vc-flr-R120' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R120'; }
	}

	verification 'vc-flr-R121' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R121'; }
	}

	verification 'vc-flr-R122' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R122'; }
	}

	verification 'vc-flr-R123' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R123'; }
	}

	verification 'vc-flr-R124' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R124'; }
	}

	verification 'vc-flr-R125' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R125'; }
	}

	verification 'vc-flr-R126' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R126'; }
	}

	verification 'vc-flr-R127' : TestVerification {
		objective { verify performLunarMissionSpecification.'flr-R127'; }
	}

	verification 'vc-flr-R129' : AnalysisVerification {
		objective { verify performLunarMissionSpecification.'flr-R129'; }
	}

	verification 'vc-flr-R130' : DemonstrationVerification {
		objective { verify performLunarMissionSpecification.'flr-R130'; }
	}
}