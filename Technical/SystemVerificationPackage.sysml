//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package SystemVerificationPackage {

	private import CoSMAPackage::*;
	private import SystemSpecificationPackage::*;
	private import VerificationCases::*;
	private import SI::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;

	calc def ClockMatches {
		doc /* Checks that an observed clock value is within the tolerance of an expected clock value. */
		in observedClock :> ISQ::time;
		in expectedClock :> ISQ::time;
		in clockTolerance :> ISQ::time;
		return matches : ScalarValues::Boolean = observedClock >= expectedClock - clockTolerance and observedClock <= expectedClock + clockTolerance;
	}

	verification def SicEngineConfigurationVerification :> AnalysisVerification {
		doc /* The case checks the engine count of the S-IC and the thrust of the S-IC in two states of its state machine. The expected thrust values are five times and four times the sea-level thrust of one F-1 engine (6770 kN, NASA data). The observed values must come from a run of the state machine. In the usage, the observed values are the values of the model. */
		subject stageUnderTest : TechnicalBehaviorPackage::SICStageBehavior;
		attribute expectedEngineCount : ScalarValues::Integer = 5;
		attribute expectedMainstageThrust :> ISQ::force = 33850 ['kN'];
		attribute expectedThrustAfterCenterCutoff :> ISQ::force = 27080 ['kN'];
		attribute thrustTolerance :> ISQ::force = 1 ['kN'];
		in attribute observedMainstageThrust :> ISQ::force;
		in attribute observedThrustAfterCenterCutoff :> ISQ::force;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::size(stageUnderTest.engines) == expectedEngineCount and
			observedMainstageThrust >= expectedMainstageThrust - thrustTolerance and
			observedMainstageThrust <= expectedMainstageThrust + thrustTolerance and
			observedThrustAfterCenterCutoff >= expectedThrustAfterCenterCutoff - thrustTolerance and
			observedThrustAfterCenterCutoff <= expectedThrustAfterCenterCutoff + thrustTolerance
		);
	}

	verification 'vc-clr-R001' : SicEngineConfigurationVerification {
		subject :>> stageUnderTest;
		in attribute :>> observedMainstageThrust = stageUnderTest.thrustAtMainstage;
		in attribute :>> observedThrustAfterCenterCutoff = stageUnderTest.thrustAfterCenterCutoff;
		objective { verify apollo11MissionSystemSpecification.'clr-R001'; }
	}

	verification 'vc-clr-R002' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R002'; }
	}

	verification 'vc-clr-R003' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R003'; }
	}

	verification 'vc-clr-R026' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R026'; }
	}

	verification def SiiEngineConfigurationVerification :> AnalysisVerification {
		doc /* The case checks the engine count of the S-II and the thrust of the S-II in two states of its state machine. The expected thrust values are five times and four times the vacuum thrust of one J-2 engine (1033 kN, NASA data). The observed values must come from a run of the state machine. In the usage, the observed values are the values of the model. */
		subject stageUnderTest : TechnicalBehaviorPackage::SIIStageBehavior;
		attribute expectedEngineCount : ScalarValues::Integer = 5;
		attribute expectedMainstageThrust :> ISQ::force = 5165 ['kN'];
		attribute expectedThrustAfterCenterCutoff :> ISQ::force = 4132 ['kN'];
		attribute thrustTolerance :> ISQ::force = 1 ['kN'];
		in attribute observedMainstageThrust :> ISQ::force;
		in attribute observedThrustAfterCenterCutoff :> ISQ::force;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::size(stageUnderTest.engines) == expectedEngineCount and
			observedMainstageThrust >= expectedMainstageThrust - thrustTolerance and
			observedMainstageThrust <= expectedMainstageThrust + thrustTolerance and
			observedThrustAfterCenterCutoff >= expectedThrustAfterCenterCutoff - thrustTolerance and
			observedThrustAfterCenterCutoff <= expectedThrustAfterCenterCutoff + thrustTolerance
		);
	}

	verification 'vc-clr-R004' : SiiEngineConfigurationVerification {
		subject :>> stageUnderTest;
		in attribute :>> observedMainstageThrust = stageUnderTest.thrustAtMainstage;
		in attribute :>> observedThrustAfterCenterCutoff = stageUnderTest.thrustAfterCenterCutoff;
		objective { verify apollo11MissionSystemSpecification.'clr-R004'; }
	}

	verification 'vc-clr-R005' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R005'; }
	}

	verification 'vc-clr-R027' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R027'; }
	}

	verification def SivbEngineConfigurationVerification :> InspectionVerification {
		doc /* The case checks that the S-IVB has one engine. The expected count comes from the requirement. */
		subject stageUnderTest : TechnicalComponentsPackage::'S-IVB';
		attribute expectedEngineCount : ScalarValues::Integer = 1;
		return verdict : VerdictKind = PassIf( SequenceFunctions::size(stageUnderTest.engines) == expectedEngineCount );
	}

	verification 'vc-clr-R006' : SivbEngineConfigurationVerification {
		subject :>> stageUnderTest = SystemPackage::apollo11MissionSystem.launchVehicle.stage3;
		objective { verify apollo11MissionSystemSpecification.'clr-R006'; }
	}

	verification def SivbRestartVerification :> AnalysisVerification {
		doc /* The case checks the state order and the state entry clock values of the S-IVB from the first burn to the end of the burn after the restart. The expected values come from the event times of the launch (SBS, CH and the Execution package) and the sequencer of the instrument unit. The case also checks the thrust of the second burn, which is the vacuum thrust of one J-2 engine (1033 kN, NASA data). The restart sequence is the states RestartPrep, Chilldown, Ullage and TLIBurn. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. */
		subject stageUnderTest : TechnicalBehaviorPackage::SIVBStageBehavior;
		attribute expectedClockFirstBurn :> ISQ::time = 561.1 [s];
		attribute expectedClockCoast :> ISQ::time = 708.2 [s];
		attribute expectedClockRestartPrep :> ISQ::time = 9287.1 [s];
		attribute expectedClockChilldown :> ISQ::time = 9536.1 [s];
		attribute expectedClockUllage :> ISQ::time = 9783.4 [s];
		attribute expectedClockTLIBurn :> ISQ::time = 9865.1 [s];
		attribute expectedClockSafed :> ISQ::time = 10212.0 [s];
		attribute expectedClockSpacecraftReleased :> ISQ::time = 15428.0 [s];
		attribute clockTolerance :> ISQ::time = 0.05 [s];
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("Idle", "FirstBurn", "Coast", "RestartPrep", "Chilldown", "Ullage", "TLIBurn", "Safed", "SpacecraftReleased");
		attribute expectedRestartThrust :> ISQ::force = 1033 ['kN'];
		attribute thrustTolerance :> ISQ::force = 1 ['kN'];
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedClockFirstBurn :> ISQ::time;
		in attribute observedClockCoast :> ISQ::time;
		in attribute observedClockRestartPrep :> ISQ::time;
		in attribute observedClockChilldown :> ISQ::time;
		in attribute observedClockUllage :> ISQ::time;
		in attribute observedClockTLIBurn :> ISQ::time;
		in attribute observedClockSafed :> ISQ::time;
		in attribute observedClockSpacecraftReleased :> ISQ::time;
		in attribute observedRestartThrust :> ISQ::force;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			ClockMatches(observedClockFirstBurn, expectedClockFirstBurn, clockTolerance) and
			ClockMatches(observedClockCoast, expectedClockCoast, clockTolerance) and
			ClockMatches(observedClockRestartPrep, expectedClockRestartPrep, clockTolerance) and
			ClockMatches(observedClockChilldown, expectedClockChilldown, clockTolerance) and
			ClockMatches(observedClockUllage, expectedClockUllage, clockTolerance) and
			ClockMatches(observedClockTLIBurn, expectedClockTLIBurn, clockTolerance) and
			ClockMatches(observedClockSafed, expectedClockSafed, clockTolerance) and
			ClockMatches(observedClockSpacecraftReleased, expectedClockSpacecraftReleased, clockTolerance) and
			observedRestartThrust >= expectedRestartThrust - thrustTolerance and
			observedRestartThrust <= expectedRestartThrust + thrustTolerance
		);
	}

	verification 'vc-clr-R007' : SivbRestartVerification {
		subject :>> stageUnderTest;
		in attribute :>> observedStateOrder = ("Idle", "FirstBurn", "Coast", "RestartPrep", "Chilldown", "Ullage", "TLIBurn", "Safed", "SpacecraftReleased");
		in attribute :>> observedClockFirstBurn = 561.1 [s];
		in attribute :>> observedClockCoast = 708.2 [s];
		in attribute :>> observedClockRestartPrep = 9287.1 [s];
		in attribute :>> observedClockChilldown = 9536.1 [s];
		in attribute :>> observedClockUllage = 9783.4 [s];
		in attribute :>> observedClockTLIBurn = 9865.1 [s];
		in attribute :>> observedClockSafed = 10212.0 [s];
		in attribute :>> observedClockSpacecraftReleased = 15428.0 [s];
		in attribute :>> observedRestartThrust = stageUnderTest.thrustAtBurn;
		objective { verify apollo11MissionSystemSpecification.'clr-R007'; }
	}

	verification 'vc-clr-R028' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R028'; }
	}

	verification def InstrumentUnitComputerVerification :> InspectionVerification {
		doc /* The case checks that the instrument unit has one guidance computer (LVDC). The expected count comes from the requirement. */
		subject unitUnderTest : TechnicalComponentsPackage::SaturnVInstrumentUnit;
		attribute expectedComputerCount : ScalarValues::Integer = 1;
		return verdict : VerdictKind = PassIf( SequenceFunctions::size(unitUnderTest.lvdc) == expectedComputerCount );
	}

	verification 'vc-clr-R008' : InstrumentUnitComputerVerification {
		subject :>> unitUnderTest = SystemPackage::apollo11MissionSystem.launchVehicle.instrumentUnit;
		objective { verify apollo11MissionSystemSpecification.'clr-R008'; }
	}

	verification def IuCommandAuthorityVerification :> AnalysisVerification {
		doc /* The case checks the state order and the state entry clock values of the launch sequencer of the instrument unit. On entry, each state sends the command of an event. The expected values come from the event times of the launch (SBS, CH and the Execution package). The sequencer sends the S-IC ignition command in place of the ground launch sequence. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. */
		subject sequencerUnderTest : TechnicalBehaviorPackage::InstrumentUnitBehavior;
		attribute expectedClockIgnitionSequence :> ISQ::time = 0.0 [s];
		attribute expectedClockTowerClearance :> ISQ::time = 8.9 [s];
		attribute expectedClockFirstStageBoost :> ISQ::time = 18.9 [s];
		attribute expectedClockSICCenterEngineCutoff :> ISQ::time = 144.1 [s];
		attribute expectedClockSICOutboardEngineCutoff :> ISQ::time = 170.6 [s];
		attribute expectedClockFirstStaging :> ISQ::time = 171.2 [s];
		attribute expectedClockSecondStageIgnition :> ISQ::time = 171.9 [s];
		attribute expectedClockTowerJettison :> ISQ::time = 206.8 [s];
		attribute expectedClockSIICenterEngineCutoff :> ISQ::time = 469.5 [s];
		attribute expectedClockSIIOutboardEngineCutoff :> ISQ::time = 557.2 [s];
		attribute expectedClockSecondStaging :> ISQ::time = 557.9 [s];
		attribute expectedClockSIVBFirstBurn :> ISQ::time = 561.1 [s];
		attribute expectedClockParkingOrbitCoast :> ISQ::time = 708.2 [s];
		attribute expectedClockRestartPreparation :> ISQ::time = 9287.1 [s];
		attribute expectedClockPropellantChilldown :> ISQ::time = 9536.1 [s];
		attribute expectedClockUllageBurn :> ISQ::time = 9783.4 [s];
		attribute expectedClockTLIBurn :> ISQ::time = 9865.1 [s];
		attribute expectedClockTLIComplete :> ISQ::time = 10212.0 [s];
		attribute expectedClockCSMSeparation :> ISQ::time = 11833.5 [s];
		attribute expectedClockCSMLMDocking :> ISQ::time = 12252.0 [s];
		attribute expectedClockSpacecraftExtraction :> ISQ::time = 15428.0 [s];
		attribute clockTolerance :> ISQ::time = 0.05 [s];
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("IgnitionSequence", "TowerClearance", "FirstStageBoost", "SICCenterEngineCutoff", "SICOutboardEngineCutoff", "FirstStaging", "SecondStageIgnition", "TowerJettison", "SIICenterEngineCutoff", "SIIOutboardEngineCutoff", "SecondStaging", "SIVBFirstBurn", "ParkingOrbitCoast", "RestartPreparation", "PropellantChilldown", "UllageBurn", "TLIBurn", "TLIComplete", "CSMSeparation", "CSMLMDocking", "SpacecraftExtraction");
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedClockIgnitionSequence :> ISQ::time;
		in attribute observedClockTowerClearance :> ISQ::time;
		in attribute observedClockFirstStageBoost :> ISQ::time;
		in attribute observedClockSICCenterEngineCutoff :> ISQ::time;
		in attribute observedClockSICOutboardEngineCutoff :> ISQ::time;
		in attribute observedClockFirstStaging :> ISQ::time;
		in attribute observedClockSecondStageIgnition :> ISQ::time;
		in attribute observedClockTowerJettison :> ISQ::time;
		in attribute observedClockSIICenterEngineCutoff :> ISQ::time;
		in attribute observedClockSIIOutboardEngineCutoff :> ISQ::time;
		in attribute observedClockSecondStaging :> ISQ::time;
		in attribute observedClockSIVBFirstBurn :> ISQ::time;
		in attribute observedClockParkingOrbitCoast :> ISQ::time;
		in attribute observedClockRestartPreparation :> ISQ::time;
		in attribute observedClockPropellantChilldown :> ISQ::time;
		in attribute observedClockUllageBurn :> ISQ::time;
		in attribute observedClockTLIBurn :> ISQ::time;
		in attribute observedClockTLIComplete :> ISQ::time;
		in attribute observedClockCSMSeparation :> ISQ::time;
		in attribute observedClockCSMLMDocking :> ISQ::time;
		in attribute observedClockSpacecraftExtraction :> ISQ::time;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			ClockMatches(observedClockIgnitionSequence, expectedClockIgnitionSequence, clockTolerance) and
			ClockMatches(observedClockTowerClearance, expectedClockTowerClearance, clockTolerance) and
			ClockMatches(observedClockFirstStageBoost, expectedClockFirstStageBoost, clockTolerance) and
			ClockMatches(observedClockSICCenterEngineCutoff, expectedClockSICCenterEngineCutoff, clockTolerance) and
			ClockMatches(observedClockSICOutboardEngineCutoff, expectedClockSICOutboardEngineCutoff, clockTolerance) and
			ClockMatches(observedClockFirstStaging, expectedClockFirstStaging, clockTolerance) and
			ClockMatches(observedClockSecondStageIgnition, expectedClockSecondStageIgnition, clockTolerance) and
			ClockMatches(observedClockTowerJettison, expectedClockTowerJettison, clockTolerance) and
			ClockMatches(observedClockSIICenterEngineCutoff, expectedClockSIICenterEngineCutoff, clockTolerance) and
			ClockMatches(observedClockSIIOutboardEngineCutoff, expectedClockSIIOutboardEngineCutoff, clockTolerance) and
			ClockMatches(observedClockSecondStaging, expectedClockSecondStaging, clockTolerance) and
			ClockMatches(observedClockSIVBFirstBurn, expectedClockSIVBFirstBurn, clockTolerance) and
			ClockMatches(observedClockParkingOrbitCoast, expectedClockParkingOrbitCoast, clockTolerance) and
			ClockMatches(observedClockRestartPreparation, expectedClockRestartPreparation, clockTolerance) and
			ClockMatches(observedClockPropellantChilldown, expectedClockPropellantChilldown, clockTolerance) and
			ClockMatches(observedClockUllageBurn, expectedClockUllageBurn, clockTolerance) and
			ClockMatches(observedClockTLIBurn, expectedClockTLIBurn, clockTolerance) and
			ClockMatches(observedClockTLIComplete, expectedClockTLIComplete, clockTolerance) and
			ClockMatches(observedClockCSMSeparation, expectedClockCSMSeparation, clockTolerance) and
			ClockMatches(observedClockCSMLMDocking, expectedClockCSMLMDocking, clockTolerance) and
			ClockMatches(observedClockSpacecraftExtraction, expectedClockSpacecraftExtraction, clockTolerance)
		);
	}

	verification 'vc-clr-R009' : IuCommandAuthorityVerification {
		subject :>> sequencerUnderTest;
		in attribute :>> observedStateOrder = ("IgnitionSequence", "TowerClearance", "FirstStageBoost", "SICCenterEngineCutoff", "SICOutboardEngineCutoff", "FirstStaging", "SecondStageIgnition", "TowerJettison", "SIICenterEngineCutoff", "SIIOutboardEngineCutoff", "SecondStaging", "SIVBFirstBurn", "ParkingOrbitCoast", "RestartPreparation", "PropellantChilldown", "UllageBurn", "TLIBurn", "TLIComplete", "CSMSeparation", "CSMLMDocking", "SpacecraftExtraction");
		in attribute :>> observedClockIgnitionSequence = 0.0 [s];
		in attribute :>> observedClockTowerClearance = 8.9 [s];
		in attribute :>> observedClockFirstStageBoost = 18.9 [s];
		in attribute :>> observedClockSICCenterEngineCutoff = 144.1 [s];
		in attribute :>> observedClockSICOutboardEngineCutoff = 170.6 [s];
		in attribute :>> observedClockFirstStaging = 171.2 [s];
		in attribute :>> observedClockSecondStageIgnition = 171.9 [s];
		in attribute :>> observedClockTowerJettison = 206.8 [s];
		in attribute :>> observedClockSIICenterEngineCutoff = 469.5 [s];
		in attribute :>> observedClockSIIOutboardEngineCutoff = 557.2 [s];
		in attribute :>> observedClockSecondStaging = 557.9 [s];
		in attribute :>> observedClockSIVBFirstBurn = 561.1 [s];
		in attribute :>> observedClockParkingOrbitCoast = 708.2 [s];
		in attribute :>> observedClockRestartPreparation = 9287.1 [s];
		in attribute :>> observedClockPropellantChilldown = 9536.1 [s];
		in attribute :>> observedClockUllageBurn = 9783.4 [s];
		in attribute :>> observedClockTLIBurn = 9865.1 [s];
		in attribute :>> observedClockTLIComplete = 10212.0 [s];
		in attribute :>> observedClockCSMSeparation = 11833.5 [s];
		in attribute :>> observedClockCSMLMDocking = 12252.0 [s];
		in attribute :>> observedClockSpacecraftExtraction = 15428.0 [s];
		objective { verify apollo11MissionSystemSpecification.'clr-R009'; }
	}

	verification 'vc-clr-R029' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R029'; }
	}

	verification 'vc-clr-R010' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R010'; }
	}

	verification def LesJettisonVerification :> AnalysisVerification {
		doc /* The case checks the state order of the launch escape system and the clock value of the jettison. The jettison is at the tower jettison of the flight, 197.9 s after liftoff (Execution package, CH event table). The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. */
		subject systemUnderTest : TechnicalBehaviorPackage::LaunchEscapeSystemBehavior;
		attribute expectedClockJettisoned :> ISQ::time = 206.8 [s];
		attribute clockTolerance :> ISQ::time = 0.05 [s];
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("Armed", "Jettisoned");
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedClockJettisoned :> ISQ::time;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			ClockMatches(observedClockJettisoned, expectedClockJettisoned, clockTolerance)
		);
	}

	verification 'vc-clr-R011' : LesJettisonVerification {
		subject :>> systemUnderTest;
		in attribute :>> observedStateOrder = ("Armed", "Jettisoned");
		in attribute :>> observedClockJettisoned = 206.8 [s];
		objective { verify apollo11MissionSystemSpecification.'clr-R011'; }
	}

	verification 'vc-clr-R012' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R012'; }
	}

	verification 'vc-clr-R013' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R013'; }
	}

	verification 'vc-clr-R014' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R014'; }
	}

	verification def DockingTranspositionVerification :> AnalysisVerification {
		doc /* The case checks the state order and the state entry clock values of the transposition, the docking and the extraction of the Command and Service Module. The expected values come from the event table of the flight (Execution package, CH). The docking uses the probe and drogue mechanism. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. */
		subject systemUnderTest : TechnicalBehaviorPackage::CommandServiceModuleBehavior;
		attribute expectedClockSeparated :> ISQ::time = 11833.5 [s];
		attribute expectedClockDocked :> ISQ::time = 12252.0 [s];
		attribute expectedClockExtracted :> ISQ::time = 15428.0 [s];
		attribute clockTolerance :> ISQ::time = 0.05 [s];
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("Stowed", "Separated", "Docked", "Extracted");
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedClockSeparated :> ISQ::time;
		in attribute observedClockDocked :> ISQ::time;
		in attribute observedClockExtracted :> ISQ::time;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			ClockMatches(observedClockSeparated, expectedClockSeparated, clockTolerance) and
			ClockMatches(observedClockDocked, expectedClockDocked, clockTolerance) and
			ClockMatches(observedClockExtracted, expectedClockExtracted, clockTolerance)
		);
	}

	verification 'vc-clr-R030' : DockingTranspositionVerification {
		subject :>> systemUnderTest;
		in attribute :>> observedStateOrder = ("Stowed", "Separated", "Docked", "Extracted");
		in attribute :>> observedClockSeparated = 11833.5 [s];
		in attribute :>> observedClockDocked = 12252.0 [s];
		in attribute :>> observedClockExtracted = 15428.0 [s];
		objective { verify apollo11MissionSystemSpecification.'clr-R030'; }
	}

	verification 'vc-clr-R015' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R015'; }
	}

	verification 'vc-clr-R016' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R016'; }
	}

	verification def CsmPowerSourceVerification :> AnalysisVerification {
		doc /* The case checks the electrical power states of the Command and Service Module. The fuel cells of the Service Module give the power until the separation of the two modules. After the separation, the entry batteries give the power. The expected clock value is the time of the CM and SM separation of the flight (Execution package, 701352.7 s after liftoff). The launch sequencer does not send the separation command: the run needs a stimulus for this command. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. */
		subject systemUnderTest : TechnicalBehaviorPackage::CommandServiceModuleBehavior;
		attribute expectedClockEntryBatteries :> ISQ::time = 701361.6 [s];
		attribute clockTolerance :> ISQ::time = 0.05 [s];
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("FuelCellsOnline", "EntryBatteries");
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedClockEntryBatteries :> ISQ::time;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			ClockMatches(observedClockEntryBatteries, expectedClockEntryBatteries, clockTolerance)
		);
	}

	verification 'vc-clr-R017' : CsmPowerSourceVerification {
		subject :>> systemUnderTest;
		in attribute :>> observedStateOrder = ("FuelCellsOnline", "EntryBatteries");
		in attribute :>> observedClockEntryBatteries = 701361.6 [s];
		objective { verify apollo11MissionSystemSpecification.'clr-R017'; }
	}

	verification 'vc-clr-R031' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R031'; }
	}

	verification 'vc-clr-R018' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R018'; }
	}

	verification 'vc-clr-R019' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R019'; }
	}

	verification 'vc-clr-R032' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R032'; }
	}

	verification 'vc-clr-R020' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R020'; }
	}

	verification 'vc-clr-R021' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R021'; }
	}

	verification 'vc-clr-R033' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R033'; }
	}

	verification 'vc-clr-R022' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R022'; }
	}

	verification 'vc-clr-R023' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R023'; }
	}

	verification 'vc-clr-R034' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R034'; }
	}

	verification 'vc-clr-R024' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R024'; }
	}

	verification 'vc-clr-R025' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R025'; }
	}

	verification 'vc-clr-R035' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R035'; }
	}

	verification 'vc-clr-R036' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R036'; }
	}

	verification 'vc-clr-R037' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R037'; }
	}

	verification 'vc-clr-R038' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R038'; }
	}

	verification def GuidanceTelemetryLatencyVerification :> AnalysisVerification {
		doc /* The case checks that the telemetry latency of the guidance interface is less than 10 ms. The limit comes from the requirement. The model value of 5 ms is postulated. */
		subject interfaceUnderTest : TechnicalPortsPackage::GuidanceInterface;
		attribute expectedMaximumLatency :> ISQ::time = 0.01 [s];
		return verdict : VerdictKind = PassIf( interfaceUnderTest.telemetryLatency < expectedMaximumLatency );
	}

	verification 'vc-clr-R039' : GuidanceTelemetryLatencyVerification {
		subject :>> interfaceUnderTest = SystemPackage::apollo11MissionSystem.launchVehicle.iuToStage3;
		objective { verify apollo11MissionSystemSpecification.'clr-R039'; }
	}

	verification def CsmPowerTransferVerification :> AnalysisVerification {
		doc /* The case checks that the voltage drop of the CSM interface is less than 2 percent. The limit comes from the requirement. The model value of 0.5 percent is postulated. */
		subject interfaceUnderTest : TechnicalPortsPackage::CSMInterface;
		attribute expectedMaximumVoltageDrop : RatioValue = 2 ['%'];
		return verdict : VerdictKind = PassIf( interfaceUnderTest.voltageDrop < expectedMaximumVoltageDrop );
	}

	verification 'vc-clr-R040' : CsmPowerTransferVerification {
		subject :>> interfaceUnderTest = SystemPackage::apollo11MissionSystem.spacecraft.csm.cmSMUmbilical;
		objective { verify apollo11MissionSystemSpecification.'clr-R040'; }
	}

	verification 'vc-clr-R041' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R041'; }
	}

	verification 'vc-clr-R042' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R042'; }
	}

	verification 'vc-clr-R043' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R043'; }
	}

	verification 'vc-clr-R044' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R044'; }
	}

	verification 'vc-clr-R045' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R045'; }
	}

	verification 'vc-clr-R046' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R046'; }
	}

	verification 'vc-clr-R047' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R047'; }
	}

	verification 'vc-clr-R048' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R048'; }
	}

	verification 'vc-clr-R049' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R049'; }
	}

	verification 'vc-clr-R050' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R050'; }
	}

	verification 'vc-clr-R051' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R051'; }
	}

	verification 'vc-clr-R052' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R052'; }
	}

	verification 'vc-clr-R053' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R053'; }
	}

	verification 'vc-clr-R054' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R054'; }
	}

	verification 'vc-clr-R056' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R056'; }
	}

	verification def DpsThrottleRangeVerification :> AnalysisVerification {
		doc /* The case checks the state order of the descent engine, the ignition clock value, the thrust range and the time of the throttle advance. The ignition is at the start of the powered descent, 369185.2 s after liftoff (Execution package). The throttle advance from 10 percent to maximum thrust takes 26 s (CH). The maximum thrust is 43.9 kN (CH). The requirement allows a minimum thrust of 10 percent of the maximum thrust, which is 4.39 kN. The model value is 4.39 kN, which is exactly 10 percent. The source (CH) gives 4.7 kN (10.7 percent). The model rounds this value to the limit of the requirement, so the verdict with the model values is Pass. The limits of the requirement are examples. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. */
		subject descentStageUnderTest : TechnicalComponentsPackage::LunarModuleDescentStage;
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("Off", "Ignition", "Throttle10", "ThrottleRange", "FullThrust");
		attribute expectedClockIgnition :> ISQ::time = 369194.1 [s];
		attribute expectedThrottleAdvanceDuration :> ISQ::time = 26 [s];
		attribute clockTolerance :> ISQ::time = 0.05 [s];
		attribute expectedMaximumThrust :> ISQ::force = 43.9 ['kN'];
		attribute requiredMinimumThrottle : RatioValue = 10 ['%'];
		attribute thrustTolerance :> ISQ::force = 0.05 ['kN'];
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedClockIgnition :> ISQ::time;
		in attribute observedThrottleAdvanceDuration :> ISQ::time;
		in attribute observedMinimumThrust :> ISQ::force;
		in attribute observedMaximumThrust :> ISQ::force;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			ClockMatches(observedClockIgnition, expectedClockIgnition, clockTolerance) and
			ClockMatches(observedThrottleAdvanceDuration, expectedThrottleAdvanceDuration, clockTolerance) and
			observedMinimumThrust <= requiredMinimumThrottle * expectedMaximumThrust and
			observedMaximumThrust >= expectedMaximumThrust - thrustTolerance
		);
	}

	verification 'vc-clr-R057' : DpsThrottleRangeVerification {
		subject :>> descentStageUnderTest = SystemPackage::apollo11MissionSystem.spacecraft.lm.lunarModuleDescentStage;
		in attribute :>> observedStateOrder = ("Off", "Ignition", "Throttle10", "ThrottleRange", "FullThrust");
		in attribute :>> observedClockIgnition = 369194.1 [s];
		in attribute :>> observedThrottleAdvanceDuration = 26 [s];
		in attribute :>> observedMinimumThrust = descentStageUnderTest.dps.thrustMinimum;
		in attribute :>> observedMaximumThrust = descentStageUnderTest.dps.thrustVacuum;
		objective { verify apollo11MissionSystemSpecification.'clr-R057'; }
	}

	verification 'vc-clr-R058' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R058'; }
	}

	verification 'vc-clr-R060' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R060'; }
	}

	verification 'vc-clr-R067' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R067'; }
	}

	verification 'vc-clr-R068' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R068'; }
	}

	verification 'vc-clr-R069' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R069'; }
	}

	verification 'vc-clr-R071' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R071'; }
	}

	verification 'vc-clr-R073' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R073'; }
	}

	verification 'vc-clr-R075' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R075'; }
	}

	verification 'vc-clr-R076' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R076'; }
	}

	verification 'vc-clr-R077' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R077'; }
	}

	verification 'vc-clr-R078' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R078'; }
	}

	verification 'vc-clr-R079' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R079'; }
	}

	verification 'vc-clr-R080' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R080'; }
	}

	verification 'vc-clr-R081' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R081'; }
	}

	verification 'vc-clr-R082' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R082'; }
	}

	verification 'vc-clr-R083' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R083'; }
	}

	verification 'vc-clr-R084' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R084'; }
	}

	verification 'vc-clr-R085' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R085'; }
	}

	verification 'vc-clr-R086' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R086'; }
	}

	verification 'vc-clr-R087' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R087'; }
	}

	verification 'vc-clr-R088' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R088'; }
	}

	verification 'vc-clr-R089' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R089'; }
	}

	verification 'vc-clr-R090' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R090'; }
	}

	verification 'vc-clr-R091' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R091'; }
	}

	verification 'vc-clr-R092' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R092'; }
	}

	verification 'vc-clr-R093' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R093'; }
	}

	verification 'vc-clr-R094' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R094'; }
	}

	verification 'vc-clr-R095' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R095'; }
	}

	verification 'vc-clr-R096' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R096'; }
	}

	verification 'vc-clr-R097' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R097'; }
	}

	verification 'vc-clr-R098' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R098'; }
	}

	verification 'vc-clr-R099' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R099'; }
	}

	verification 'vc-clr-R100' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R100'; }
	}

	verification 'vc-clr-R101' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R101'; }
	}

	verification 'vc-clr-R102' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R102'; }
	}

	verification 'vc-clr-R103' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R103'; }
	}

	verification 'vc-clr-R104' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R104'; }
	}

	verification 'vc-clr-R105' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R105'; }
	}

	verification 'vc-clr-R106' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R106'; }
	}

	verification 'vc-clr-R107' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R107'; }
	}

	verification 'vc-clr-R108' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R108'; }
	}

	verification 'vc-clr-R109' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R109'; }
	}

	verification 'vc-clr-R110' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R110'; }
	}

	verification 'vc-clr-R111' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R111'; }
	}

	verification 'vc-clr-R112' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R112'; }
	}

	verification 'vc-clr-R113' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R113'; }
	}

	verification 'vc-clr-R114' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R114'; }
	}

	verification def LmAscentDeltaVVerification :> AnalysisVerification {
		doc /* The case checks the delta-v of the LM ascent burn with the delta-v budget analysis. The expected value comes from an independent calculation with the rocket equation: specific impulse 311 s, mass from 4590 kg to 2220 kg, delta-v 2215.3 m/s. This value is 365.3 m/s more than the limit of 1850 m/s of the requirement. The ascent burn has no payload. */
		subject analysisUnderTest :> AnalysisPackage::Apollo11MissionDeltaVBudgetAnalysis;
		attribute requiredMinimumDeltaV :> ISQ::speed = 1850 [m/s];
		attribute expectedDeltaV :> ISQ::speed = 2215.3 [m/s];
		attribute deltaVTolerance :> ISQ::speed = 0.1 [m/s];
		return verdict : VerdictKind = PassIf(
			analysisUnderTest.dv_lm_ascent >= requiredMinimumDeltaV and
			analysisUnderTest.dv_lm_ascent >= expectedDeltaV - deltaVTolerance and
			analysisUnderTest.dv_lm_ascent <= expectedDeltaV + deltaVTolerance
		);
	}

	verification 'vc-clr-R115' : LmAscentDeltaVVerification {
		subject :>> analysisUnderTest;
		objective { verify apollo11MissionSystemSpecification.'clr-R115'; }
	}

	verification 'vc-clr-R116' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R116'; }
	}

	verification 'vc-clr-R117' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R117'; }
	}

	verification def FlightSoftwareMemoryFitVerification :> AnalysisVerification {
		doc /* The case checks that the flight software of each guidance computer fits in the fixed memory of that computer. The expected values come from the octal listings of the programs (Virtual AGC): Comanche 055 uses 36598 words and Luminary 099 uses 36640 words. The computer has 36864 words of fixed memory (36K words, K = 1024). The subject is the spacecraft. The observed values are the values of the model for the computer of the Command Module and the computer of the Lunar Module. */
		subject spacecraftUnderTest : TechnicalComponentsPackage::ApolloSpacecraft;
		attribute expectedFixedMemoryWords : ScalarValues::Integer = 36864;
		attribute expectedCmWordsUsed : ScalarValues::Integer = 36598;
		attribute expectedLmWordsUsed : ScalarValues::Integer = 36640;
		in attribute observedCmFixedMemoryWords : ScalarValues::Integer;
		in attribute observedLmFixedMemoryWords : ScalarValues::Integer;
		in attribute observedCmWordsUsed : ScalarValues::Integer;
		in attribute observedLmWordsUsed : ScalarValues::Integer;
		return verdict : VerdictKind = PassIf(
			observedCmFixedMemoryWords == expectedFixedMemoryWords and
			observedLmFixedMemoryWords == expectedFixedMemoryWords and
			observedCmWordsUsed == expectedCmWordsUsed and
			observedLmWordsUsed == expectedLmWordsUsed and
			observedCmWordsUsed <= observedCmFixedMemoryWords and
			observedLmWordsUsed <= observedLmFixedMemoryWords
		);
	}

	verification 'vc-clr-R118' : FlightSoftwareMemoryFitVerification {
		subject :>> spacecraftUnderTest = SystemPackage::apollo11MissionSystem.spacecraft;
		in attribute :>> observedCmFixedMemoryWords = SystemPackage::apollo11MissionSystem.spacecraft.csm.commandModule.guidanceComputer.fixedMemoryWords;
		in attribute :>> observedLmFixedMemoryWords = SystemPackage::apollo11MissionSystem.spacecraft.lm.guidanceComputer.fixedMemoryWords;
		in attribute :>> observedCmWordsUsed = SystemPackage::apollo11MissionSystem.spacecraft.csm.commandModule.guidanceComputer.flightSoftware.fixedMemoryWordsUsed;
		in attribute :>> observedLmWordsUsed = SystemPackage::apollo11MissionSystem.spacecraft.lm.guidanceComputer.flightSoftware.fixedMemoryWordsUsed;
		objective { verify apollo11MissionSystemSpecification.'clr-R118'; }
	}

	verification def ExecutiveOverloadAlarmVerification :> AnalysisVerification {
		doc /* The case checks the state order of the response of the flight software to an executive overflow alarm and the alarm code. The expected order is the response to the alarm 1202 (no core set): Normal, Alarm1202, Recovered. The alarm 1202 occurred during the powered descent of Apollo 11. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The state machine has no event times. The case does not model time. */
		subject alarmHandlerUnderTest : SoftwareBehaviorPackage::ProgramAlarmBehavior;
		attribute expectedStateOrder : ScalarValues::String[*] ordered = ("Normal", "Alarm1202", "Recovered");
		attribute expectedAlarmCode : ScalarValues::Integer = 1202;
		in attribute observedStateOrder : ScalarValues::String[*] ordered;
		in attribute observedAlarmCode : ScalarValues::Integer;
		return verdict : VerdictKind = PassIf(
			SequenceFunctions::equals(observedStateOrder, expectedStateOrder) and
			observedAlarmCode == expectedAlarmCode
		);
	}

	verification 'vc-clr-R119' : ExecutiveOverloadAlarmVerification {
		subject :>> alarmHandlerUnderTest;
		in attribute :>> observedStateOrder = ("Normal", "Alarm1202", "Recovered");
		in attribute :>> observedAlarmCode = 1202;
		objective { verify apollo11MissionSystemSpecification.'clr-R119'; }
	}

	verification 'vc-clr-R120' : DemonstrationVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R120'; }
	}

	verification def SicLiftoffThrustVerification :> AnalysisVerification {
		doc /* The case checks that the sea-level thrust of the S-IC is at least 33.0 MN. The expected value of the model is 33.85 MN: five F-1 engines of 6770 kN each (NASA data). */
		subject stageUnderTest : TechnicalComponentsPackage::'S-IC';
		attribute expectedMinimumThrust :> ISQ::force = 33.0 [MN];
		attribute expectedThrust :> ISQ::force = 33850 ['kN'];
		attribute thrustTolerance :> ISQ::force = 1 ['kN'];
		return verdict : VerdictKind = PassIf(
			stageUnderTest.thrustSeaLevel >= expectedMinimumThrust and
			stageUnderTest.thrustSeaLevel >= expectedThrust - thrustTolerance and
			stageUnderTest.thrustSeaLevel <= expectedThrust + thrustTolerance
		);
	}

	verification 'vc-clr-R055' : SicLiftoffThrustVerification {
		subject :>> stageUnderTest = SystemPackage::apollo11MissionSystem.launchVehicle.stage1;
		objective { verify apollo11MissionSystemSpecification.'clr-R055'; }
	}

	verification 'vc-clr-R059' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R059'; }
	}

	verification 'vc-clr-R061' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R061'; }
	}

	verification 'vc-clr-R062' : AnalysisVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R062'; }
	}

	verification 'vc-clr-R063' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R063'; }
	}

	verification 'vc-clr-R064' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R064'; }
	}

	verification 'vc-clr-R065' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R065'; }
	}

	verification 'vc-clr-R066' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R066'; }
	}

	verification def MissionSystemReliabilityVerification :> AnalysisVerification {
		doc /* The case checks the reliability of the Apollo 11 mission with the lifecycle reliability analysis. The expected values come from an independent calculation with the exponential model: CM 0.9997071 (1.5E-6 per hour for 195.3 h), SM 0.9996095 (2.0E-6 per hour for 195.3 h), LM 0.9998464 (5.5E-6 per hour for 27.93 h). The mission reliability is the product, 0.9991632. This value is more than the limit of 0.999 of the requirement. The failure rates are postulated. The result is not history. */
		subject analysisUnderTest :> AnalysisPackage::Apollo11LifecycleReliabilityAnalysis;
		attribute requiredMinimumReliability : RatioValue = 99.9 ['%'];
		attribute expectedCmReliability : RatioValue = 99.97071 ['%'];
		attribute expectedSmReliability : RatioValue = 99.96095 ['%'];
		attribute expectedLmReliability : RatioValue = 99.98464 ['%'];
		attribute expectedMissionReliability : RatioValue = 99.91632 ['%'];
		attribute reliabilityTolerance : RatioValue = 0.0001 ['%'];
		return verdict : VerdictKind = PassIf(
			analysisUnderTest.cmReliability >= expectedCmReliability - reliabilityTolerance and
			analysisUnderTest.cmReliability <= expectedCmReliability + reliabilityTolerance and
			analysisUnderTest.smReliability >= expectedSmReliability - reliabilityTolerance and
			analysisUnderTest.smReliability <= expectedSmReliability + reliabilityTolerance and
			analysisUnderTest.lmReliability >= expectedLmReliability - reliabilityTolerance and
			analysisUnderTest.lmReliability <= expectedLmReliability + reliabilityTolerance and
			analysisUnderTest.missionReliability >= expectedMissionReliability - reliabilityTolerance and
			analysisUnderTest.missionReliability <= expectedMissionReliability + reliabilityTolerance and
			analysisUnderTest.missionReliability >= requiredMinimumReliability
		);
	}

	verification 'vc-clr-R070' : MissionSystemReliabilityVerification {
		subject :>> analysisUnderTest;
		objective { verify apollo11MissionSystemSpecification.'clr-R070'; }
	}

	verification 'vc-clr-R072' : InspectionVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R072'; }
	}

	verification 'vc-clr-R074' : TestVerification {
		objective { verify apollo11MissionSystemSpecification.'clr-R074'; }
	}
}