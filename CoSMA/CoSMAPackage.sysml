//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

library package CoSMAPackage {

	private import NumericalFunctions::*;
	private import States::*;
	private import ISQ::*;
	private import SI::*;
	private import MeasurementReferences::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import VerificationCases::*;
	
    part def MassedComponent {
        part subcomponents : MassedComponent [*] default null;
        attribute mass :> ISQ::mass;
        attribute totalMass :> ISQ::mass = mass + sum(subcomponents.totalMass);
    }

	abstract action def Operation;
	
	abstract action def Function {
		action subfunctions[*] : Function :>> subactions;
	}

	abstract part def SystemOfInterest;
	abstract part def LogicalComponent;

	abstract part def TechnicalComponent {
		attribute failureRate :> ISQ::frequency;
	}

	abstract part def SoftwareComponent :> TechnicalComponent;
	abstract part def HardwareComponent :> TechnicalComponent, MassedComponent;

	abstract part def PowerProvider :> HardwareComponent {
		attribute powerGenerated :> ISQ::power default 0 [W];	
	}

	abstract part def PowerConsumer :> HardwareComponent {
		attribute powerLoad :> ISQ::power;	
	}
	
	part def Program {
		part missions[1..*] : Mission;
	}

	state def Phase :> StateAction;

	part def Capability;

	part def Astronaut :> Person;

	abstract part def MannedSpaceMission :> Mission {
		part crew[1..*] : Astronaut;
	}

	abstract part def Mission {
		requirement goals[0..*] : Goal;
		part system : System;
		part context : Context;
		exhibit state phases : StateAction;
		part requiredCapabilities[0..*];
		abstract connection capabilityToGoals[*] : CapabilityToGoalDerivation;
		attribute plannedDuration :> ISQ::duration;

		attribute researchAndDevelopmentCost :> currency;
		attribute manufacturingCost :> currency;
		attribute operationsCost :> currency;
		attribute personnelCost :> currency;		
	}

	abstract connection def CapabilityToGoalDerivation {
		ref part capability[1] : Capability :> participant; 
		ref requirement goals[1..*] : Goal :> participant; 
	}

	requirement def Goal;

	item def Concern;

	abstract verification def CoSMAVerification :> VerificationCase {
		doc /* Base definition of the verification cases of the model. A case verifies requirements with one method of the standard library (VerificationMethodKind). A case that has expected values gives them as attributes and returns a verdict with PassIf. A case without a body is a placeholder: it names the requirement and the method only. */
	}

	verification def InspectionVerification :> CoSMAVerification {
		doc /* The requirement is verified by inspection: a visual check of the design, the drawings or the documents. No operation of the hardware is made. */
		metadata VerificationMethod { kind = VerificationMethodKind::inspect; }
	}

	verification def AnalysisVerification :> CoSMAVerification {
		doc /* The requirement is verified by analysis: a calculation, a model run or a comparison with similar hardware. No hardware test is made. */
		metadata VerificationMethod { kind = VerificationMethodKind::analyze; }
	}

	verification def DemonstrationVerification :> CoSMAVerification {
		doc /* The requirement is verified by demonstration: the item is operated, and the result is observed without a measurement. */
		metadata VerificationMethod { kind = VerificationMethodKind::demo; }
	}

	verification def TestVerification :> CoSMAVerification {
		doc /* The requirement is verified by test: a measurement of the hardware or the software under controlled conditions. */
		metadata VerificationMethod { kind = VerificationMethodKind::test; }
	}

	enum def StakeholderInfluenceKind {
		enum direct;
		enum indirect;
	}

	enum def StakeholderInfluenceLevel {
		enum high;
		enum medium;
		enum low;
	}	

	part def Person;

	requirement def StakeholderNeed;

	part def Stakeholder {
		attribute influenceLevel: StakeholderInfluenceLevel;
		attribute influenceKind: StakeholderInfluenceKind;
		item concerns[*]: Concern;
		requirement needs[*]: StakeholderNeed;
	}
	
	part def Context :> System {
		part externalSystems[*] : System;
	}
	
	part def System :> MassedComponent {
		
	}
	
	part def SystemOfSystems :> System {
		part constituentSystems[*] : ConstituentSystem;
	}
	
	part def ConstituentSystem :> System {
		
	}

}