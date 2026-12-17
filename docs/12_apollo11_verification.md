# Apollo 11 Mission: Verification


## 1. Introduction

This document lists the verification cases of the Apollo 11 model. A verification case (`verification`) has an objective. The objective names the requirements that the case verifies (`verify`). Each requirement of the mission level (HLR), of the functional level (FLR) and of the technical level (CLR) has one case. The stakeholder needs have no case.

Each case uses one verification method. The method is the base definition of the case:

| Method | Base definition | Meaning |
|--------|-----------------|---------|
| Inspect | `InspectionVerification` | A visual check of the design, the drawings or the documents. No operation of the hardware is made. |
| Analyze | `AnalysisVerification` | A calculation, a model run or a comparison with similar hardware. No hardware test is made. |
| Demo | `DemonstrationVerification` | The item is operated and the result is observed without a measurement. |
| Test | `TestVerification` | A measurement of the hardware or of the software under controlled conditions. |

There are two kinds of case:

* **Executable.** The case is typed by its own case definition. The definition has expected values (attributes) and returns a verdict with `PassIf`. The case definition is in section 7.
* **Placeholder.** The case is typed by a base definition of a method only. It names the requirement and the method. It has no expected value and no verdict.

**Limits of the model:**

* A verdict of an executable case is not a test result of the Apollo 11 flight. In a case, the observed values are the planned values of the model. A run of the state machines must give the observed values.
* The requirements are examples. They are not the original Apollo requirements.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Coverage Summary

The table shows, for each level, how many requirements have at least one verification case.

| Level | Requirements | With a case | With an executable case | Cases | Executable cases | Placeholder cases |
|-------|--------------|-------------|-------------------------|-------|------------------|-------------------|
| Mission (HLR) | 53 | 53 | 4 | 53 | 4 | 49 |
| Functional (FLR) | 125 | 125 | 13 | 119 | 7 | 112 |
| Technical (CLR) | 120 | 120 | 17 | 120 | 17 | 103 |
| **Total** | **298** | **298** | **34** | **292** | **28** | **264** |

The table shows the number of cases for each verification method.

| Level | Inspect | Analyze | Demo | Test |
|-------|---------|---------|------|------|
| HLR | 9 | 12 | 17 | 15 |
| FLR | 6 | 21 | 53 | 39 |
| CLR | 18 | 37 | 9 | 56 |
| All | 33 | 70 | 79 | 110 |


## 3. Cases for the Mission Requirements (HLR)

| Case | Verifies | Method | Kind | Case definition |
|------|----------|--------|------|-----------------|
| <a id="vchlrR004"></a>**vc-hlr-R004** | [HLR-R004](./03_apollo11_mission_requirements.md#CommunicationUptimeRequirement) CommunicationUptimeRequirement | Analyze | Executable | [CommunicationsUptimeVerification](#CommunicationsUptimeVerification) |
| <a id="vchlrR002"></a>**vc-hlr-R002** | [HLR-R002](./03_apollo11_mission_requirements.md#LunarLanderSoftLandingRequirement) LunarLanderSoftLandingRequirement | Analyze | Executable | [LandingAccuracyVerification](#LandingAccuracyVerification) |
| <a id="vchlrR067"></a>**vc-hlr-R067** | [HLR-R067](./03_apollo11_mission_requirements.md#ElectricalPowerAvailability) ElectricalPowerAvailability | Analyze | Executable | [PowerReserveVerification](#PowerReserveVerification) |
| <a id="vchlrR065"></a>**vc-hlr-R065** | [HLR-R065](./03_apollo11_mission_requirements.md#CriticalSystemAvailability) CriticalSystemAvailability | Analyze | Executable | [PhaseReliabilityVerification](#PhaseReliabilityVerification) |
| <a id="vchlrR001"></a>**vc-hlr-R001** | [HLR-R001](./03_apollo11_mission_requirements.md#CrewReturnSafetyRequirement) CrewReturnSafetyRequirement | Demo | Placeholder | — |
| <a id="vchlrR003"></a>**vc-hlr-R003** | [HLR-R003](./03_apollo11_mission_requirements.md#TransLunarInjectionAccuracyRequirement) TransLunarInjectionAccuracyRequirement | Analyze | Placeholder | — |
| <a id="vchlrR006"></a>**vc-hlr-R006** | [HLR-R006](./03_apollo11_mission_requirements.md#LunarSampleCollectionQuantityRequirement) LunarSampleCollectionQuantityRequirement | Test | Placeholder | — |
| <a id="vchlrR007"></a>**vc-hlr-R007** | [HLR-R007](./03_apollo11_mission_requirements.md#ScientificInstrumentDeploymentRequirement) ScientificInstrumentDeploymentRequirement | Demo | Placeholder | — |
| <a id="vchlrR008"></a>**vc-hlr-R008** | [HLR-R008](./03_apollo11_mission_requirements.md#LunarVisualDocumentationRequirement) LunarVisualDocumentationRequirement | Inspect | Placeholder | — |
| <a id="vchlrR009"></a>**vc-hlr-R009** | [HLR-R009](./03_apollo11_mission_requirements.md#NationalSymbolDeploymentRequirement) NationalSymbolDeploymentRequirement | Demo | Placeholder | — |
| <a id="vchlrR010"></a>**vc-hlr-R010** | [HLR-R010](./03_apollo11_mission_requirements.md#PlanetaryProtectionQuarantineRequirement) PlanetaryProtectionQuarantineRequirement | Inspect | Placeholder | — |
| <a id="vchlrR026"></a>**vc-hlr-R026** | [HLR-R026](./03_apollo11_mission_requirements.md#WasteManagementEffectiveness) WasteManagementEffectiveness | Demo | Placeholder | — |
| <a id="vchlrR028"></a>**vc-hlr-R028** | [HLR-R028](./03_apollo11_mission_requirements.md#CrewSleepEnvironmentQuality) CrewSleepEnvironmentQuality | Test | Placeholder | — |
| <a id="vchlrR030"></a>**vc-hlr-R030** | [HLR-R030](./03_apollo11_mission_requirements.md#CrewAlarmResponseTime) CrewAlarmResponseTime | Test | Placeholder | — |
| <a id="vchlrR032"></a>**vc-hlr-R032** | [HLR-R032](./03_apollo11_mission_requirements.md#LunarLanderToOrbiterVoiceComm) LunarLanderToOrbiterVoiceComm | Demo | Placeholder | — |
| <a id="vchlrR033"></a>**vc-hlr-R033** | [HLR-R033](./03_apollo11_mission_requirements.md#ExtravehicularMobilityUnitLifeSupportDuration) ExtravehicularMobilityUnitLifeSupportDuration | Test | Placeholder | — |
| <a id="vchlrR035"></a>**vc-hlr-R035** | [HLR-R035](./03_apollo11_mission_requirements.md#ExtravehicularMobilityUnitDexterityForTasks) ExtravehicularMobilityUnitDexterityForTasks | Demo | Placeholder | — |
| <a id="vchlrR036"></a>**vc-hlr-R036** | [HLR-R036](./03_apollo11_mission_requirements.md#LunarSurfaceMobilityRange) LunarSurfaceMobilityRange | Test | Placeholder | — |
| <a id="vchlrR037"></a>**vc-hlr-R037** | [HLR-R037](./03_apollo11_mission_requirements.md#ExtravehicularActivityToolSecurity) ExtravehicularActivityToolSecurity | Inspect | Placeholder | — |
| <a id="vchlrR038"></a>**vc-hlr-R038** | [HLR-R038](./03_apollo11_mission_requirements.md#SamplePristinePreservation) SamplePristinePreservation | Test | Placeholder | — |
| <a id="vchlrR040"></a>**vc-hlr-R040** | [HLR-R040](./03_apollo11_mission_requirements.md#SampleGeologicalContext) SampleGeologicalContext | Inspect | Placeholder | — |
| <a id="vchlrR045"></a>**vc-hlr-R045** | [HLR-R045](./03_apollo11_mission_requirements.md#CriticalComponentRedundancy) CriticalComponentRedundancy | Analyze | Placeholder | — |
| <a id="vchlrR046"></a>**vc-hlr-R046** | [HLR-R046](./03_apollo11_mission_requirements.md#AbortSequenceExecutionTime) AbortSequenceExecutionTime | Demo | Placeholder | — |
| <a id="vchlrR047"></a>**vc-hlr-R047** | [HLR-R047](./03_apollo11_mission_requirements.md#ManualOverrideResponseTime) ManualOverrideResponseTime | Test | Placeholder | — |
| <a id="vchlrR048"></a>**vc-hlr-R048** | [HLR-R048](./03_apollo11_mission_requirements.md#GroundSegmentDataUpdateFrequency) GroundSegmentDataUpdateFrequency | Test | Placeholder | — |
| <a id="vchlrR049"></a>**vc-hlr-R049** | [HLR-R049](./03_apollo11_mission_requirements.md#LunarLanderAscentReadinessTime) LunarLanderAscentReadinessTime | Analyze | Placeholder | — |
| <a id="vchlrR050"></a>**vc-hlr-R050** | [HLR-R050](./03_apollo11_mission_requirements.md#FlightSoftwareUpdateTime) FlightSoftwareUpdateTime | Demo | Placeholder | — |
| <a id="vchlrR052"></a>**vc-hlr-R052** | [HLR-R052](./03_apollo11_mission_requirements.md#CrewEmergencyMedicalProficiency) CrewEmergencyMedicalProficiency | Demo | Placeholder | — |
| <a id="vchlrR053"></a>**vc-hlr-R053** | [HLR-R053](./03_apollo11_mission_requirements.md#InFlightProcedureErrorRate) InFlightProcedureErrorRate | Demo | Placeholder | — |
| <a id="vchlrR054"></a>**vc-hlr-R054** | [HLR-R054](./03_apollo11_mission_requirements.md#CrewNutritionAndHydration) CrewNutritionAndHydration | Test | Placeholder | — |
| <a id="vchlrR055"></a>**vc-hlr-R055** | [HLR-R055](./03_apollo11_mission_requirements.md#CrewPsychologicalState) CrewPsychologicalState | Test | Placeholder | — |
| <a id="vchlrR057"></a>**vc-hlr-R057** | [HLR-R057](./03_apollo11_mission_requirements.md#MicrometeoroidPenetrationRisk) MicrometeoroidPenetrationRisk | Analyze | Placeholder | — |
| <a id="vchlrR059"></a>**vc-hlr-R059** | [HLR-R059](./03_apollo11_mission_requirements.md#LunarElementEnvironmentalResistance) LunarElementEnvironmentalResistance | Test | Placeholder | — |
| <a id="vchlrR060"></a>**vc-hlr-R060** | [HLR-R060](./03_apollo11_mission_requirements.md#PostFlightDataArchiving) PostFlightDataArchiving | Inspect | Placeholder | — |
| <a id="vchlrR005"></a>**vc-hlr-R005** | [HLR-R005](./03_apollo11_mission_requirements.md#SustainedCabinHabitability) SustainedCabinHabitability | Test | Placeholder | — |
| <a id="vchlrR011"></a>**vc-hlr-R011** | [HLR-R011](./03_apollo11_mission_requirements.md#TrajectoryNavigationPrecision) TrajectoryNavigationPrecision | Analyze | Placeholder | — |
| <a id="vchlrR061"></a>**vc-hlr-R061** | [HLR-R061](./03_apollo11_mission_requirements.md#PropulsionSystemMissionReliability) PropulsionSystemMissionReliability | Analyze | Placeholder | — |
| <a id="vchlrR062"></a>**vc-hlr-R062** | [HLR-R062](./03_apollo11_mission_requirements.md#MechanicalLoadResilience) MechanicalLoadResilience | Test | Placeholder | — |
| <a id="vchlrR063"></a>**vc-hlr-R063** | [HLR-R063](./03_apollo11_mission_requirements.md#LiveVisualBroadcast) LiveVisualBroadcast | Demo | Placeholder | — |
| <a id="vchlrR064"></a>**vc-hlr-R064** | [HLR-R064](./03_apollo11_mission_requirements.md#ExtendedScientificOperation) ExtendedScientificOperation | Demo | Placeholder | — |
| <a id="vchlrR066"></a>**vc-hlr-R066** | [HLR-R066](./03_apollo11_mission_requirements.md#PublicSupportAndAffairsManagement) PublicSupportAndAffairsManagement | Inspect | Placeholder | — |
| <a id="vchlrR068"></a>**vc-hlr-R068** | [HLR-R068](./03_apollo11_mission_requirements.md#LaunchWindowPrecision) LaunchWindowPrecision | Demo | Placeholder | — |
| <a id="vchlrR069"></a>**vc-hlr-R069** | [HLR-R069](./03_apollo11_mission_requirements.md#OperationalWorkaroundProtocol) OperationalWorkaroundProtocol | Inspect | Placeholder | — |
| <a id="vchlrR070"></a>**vc-hlr-R070** | [HLR-R070](./03_apollo11_mission_requirements.md#EntryCorridorAccuracy) EntryCorridorAccuracy | Analyze | Placeholder | — |
| <a id="vchlrR071"></a>**vc-hlr-R071** | [HLR-R071](./03_apollo11_mission_requirements.md#SplashdownRecoveryTime) SplashdownRecoveryTime | Demo | Placeholder | — |
| <a id="vchlrR072"></a>**vc-hlr-R072** | [HLR-R072](./03_apollo11_mission_requirements.md#RendezvousAndDockingSuccess) RendezvousAndDockingSuccess | Demo | Placeholder | — |
| <a id="vchlrR073"></a>**vc-hlr-R073** | [HLR-R073](./03_apollo11_mission_requirements.md#EVADuration) EVADuration | Inspect | Placeholder | — |
| <a id="vchlrR074"></a>**vc-hlr-R074** | [HLR-R074](./03_apollo11_mission_requirements.md#UpperStageDisposal) UpperStageDisposal | Analyze | Placeholder | — |
| <a id="vchlrR075"></a>**vc-hlr-R075** | [HLR-R075](./03_apollo11_mission_requirements.md#DescentAndSurfaceAbortCapability) DescentAndSurfaceAbortCapability | Demo | Placeholder | — |
| <a id="vchlrR076"></a>**vc-hlr-R076** | [HLR-R076](./03_apollo11_mission_requirements.md#LunarDustExposure) LunarDustExposure | Demo | Placeholder | — |
| <a id="vchlrR077"></a>**vc-hlr-R077** | [HLR-R077](./03_apollo11_mission_requirements.md#SurfaceBearingStability) SurfaceBearingStability | Test | Placeholder | — |
| <a id="vchlrR078"></a>**vc-hlr-R078** | [HLR-R078](./03_apollo11_mission_requirements.md#IntegratedInterfaceCompatibility) IntegratedInterfaceCompatibility | Test | Placeholder | — |
| <a id="vchlrR079"></a>**vc-hlr-R079** | [HLR-R079](./03_apollo11_mission_requirements.md#CrewSimulatorTrainingDuration) CrewSimulatorTrainingDuration | Inspect | Placeholder | — |


## 4. Cases for the Functional Requirements (FLR)

| Case | Verifies | Method | Kind | Case definition |
|------|----------|--------|------|-----------------|
| <a id="vcflrR001"></a>**vc-flr-R001** | [FLR-R001](./05_apollo11_functional_requirements.md#PropellantLoadingRequirement) PropellantLoadingRequirement | Demo | Placeholder | — |
| <a id="vcflrR002"></a>**vc-flr-R002** | [FLR-R002](./05_apollo11_functional_requirements.md#ConsumableConditioningRequirement) ConsumableConditioningRequirement | Test | Placeholder | — |
| <a id="vcflrR003"></a>**vc-flr-R003** | [FLR-R003](./05_apollo11_functional_requirements.md#CrewIngressRequirement) CrewIngressRequirement | Demo | Placeholder | — |
| <a id="vcflrR004"></a>**vc-flr-R004** | [FLR-R004](./05_apollo11_functional_requirements.md#CabinPressurizationRequirement) CabinPressurizationRequirement | Test | Placeholder | — |
| <a id="vcflrR005"></a>**vc-flr-R005** | [FLR-R005](./05_apollo11_functional_requirements.md#CountdownSequencingRequirement) CountdownSequencingRequirement, [FLR-R007](./05_apollo11_functional_requirements.md#Stage1ThrustInitiationRequirement) Stage1ThrustInitiationRequirement | Demo | Executable | [FirstStageIgnitionSequenceVerification](#FirstStageIgnitionSequenceVerification) |
| <a id="vcflrR006"></a>**vc-flr-R006** | [FLR-R006](./05_apollo11_functional_requirements.md#CountdownAbortRequirement) CountdownAbortRequirement | Demo | Placeholder | — |
| <a id="vcflrR008"></a>**vc-flr-R008** | [FLR-R008](./05_apollo11_functional_requirements.md#Stage1ThrustMagnitudeRequirement) Stage1ThrustMagnitudeRequirement | Analyze | Placeholder | — |
| <a id="vcflrR009"></a>**vc-flr-R009** | [FLR-R009](./05_apollo11_functional_requirements.md#Stage2ThrustInitiationRequirement) Stage2ThrustInitiationRequirement | Demo | Executable | [SecondStageIgnitionVerification](#SecondStageIgnitionVerification) |
| <a id="vcflrR010"></a>**vc-flr-R010** | [FLR-R010](./05_apollo11_functional_requirements.md#Stage2PropulsionRequirement) Stage2PropulsionRequirement | Test | Placeholder | — |
| <a id="vcflrR011"></a>**vc-flr-R011** | [FLR-R011](./05_apollo11_functional_requirements.md#OrbitInsertionThrustInitiationRequirement) OrbitInsertionThrustInitiationRequirement, [FLR-R012](./05_apollo11_functional_requirements.md#OrbitInsertionThrustTerminationRequirement) OrbitInsertionThrustTerminationRequirement | Demo | Executable | [ThirdStageBurnVerification](#ThirdStageBurnVerification) |
| <a id="vcflrR013"></a>**vc-flr-R013** | [FLR-R013](./05_apollo11_functional_requirements.md#AscentGuidanceRequirement) AscentGuidanceRequirement | Analyze | Placeholder | — |
| <a id="vcflrR014"></a>**vc-flr-R014** | [FLR-R014](./05_apollo11_functional_requirements.md#AscentStagingCommandRequirement) AscentStagingCommandRequirement, [FLR-R128](./05_apollo11_functional_requirements.md#SpentStageSeparationRequirement) SpentStageSeparationRequirement | Demo | Executable | [StageSeparationCommandVerification](#StageSeparationCommandVerification) |
| <a id="vcflrR015"></a>**vc-flr-R015** | [FLR-R015](./05_apollo11_functional_requirements.md#CrewAscentMonitoringRequirement) CrewAscentMonitoringRequirement | Demo | Placeholder | — |
| <a id="vcflrR016"></a>**vc-flr-R016** | [FLR-R016](./05_apollo11_functional_requirements.md#CrewAscentAbortRequirement) CrewAscentAbortRequirement | Demo | Placeholder | — |
| <a id="vcflrR017"></a>**vc-flr-R017** | [FLR-R017](./05_apollo11_functional_requirements.md#GroundTelemetryAnalysisRequirement) GroundTelemetryAnalysisRequirement | Test | Placeholder | — |
| <a id="vcflrR018"></a>**vc-flr-R018** | [FLR-R018](./05_apollo11_functional_requirements.md#GroundPerformanceVerificationRequirement) GroundPerformanceVerificationRequirement | Demo | Placeholder | — |
| <a id="vcflrR019"></a>**vc-flr-R019** | [FLR-R019](./05_apollo11_functional_requirements.md#TliThrustInitiationRequirement) TliThrustInitiationRequirement | Demo | Executable | [TranslunarInjectionBurnVerification](#TranslunarInjectionBurnVerification) |
| <a id="vcflrR020"></a>**vc-flr-R020** | [FLR-R020](./05_apollo11_functional_requirements.md#TliThrustControlRequirement) TliThrustControlRequirement | Analyze | Placeholder | — |
| <a id="vcflrR021"></a>**vc-flr-R021** | [FLR-R021](./05_apollo11_functional_requirements.md#ModuleSeparationRequirement) ModuleSeparationRequirement, [FLR-R022](./05_apollo11_functional_requirements.md#ModuleRepositioningRequirement) ModuleRepositioningRequirement, [FLR-R023](./05_apollo11_functional_requirements.md#ModuleConnectionRequirement) ModuleConnectionRequirement, [FLR-R118](./05_apollo11_functional_requirements.md#LanderExtractionRequirement) LanderExtractionRequirement | Demo | Executable | [TranspositionDockingVerification](#TranspositionDockingVerification) |
| <a id="vcflrR024"></a>**vc-flr-R024** | [FLR-R024](./05_apollo11_functional_requirements.md#InSpacePropulsionRequirement) InSpacePropulsionRequirement | Test | Placeholder | — |
| <a id="vcflrR025"></a>**vc-flr-R025** | [FLR-R025](./05_apollo11_functional_requirements.md#AttitudeControlRequirement) AttitudeControlRequirement | Test | Placeholder | — |
| <a id="vcflrR026"></a>**vc-flr-R026** | [FLR-R026](./05_apollo11_functional_requirements.md#NavigationalDataAcquisitionRequirement) NavigationalDataAcquisitionRequirement | Demo | Placeholder | — |
| <a id="vcflrR027"></a>**vc-flr-R027** | [FLR-R027](./05_apollo11_functional_requirements.md#TrajectoryCalculationRequirement) TrajectoryCalculationRequirement | Test | Placeholder | — |
| <a id="vcflrR028"></a>**vc-flr-R028** | [FLR-R028](./05_apollo11_functional_requirements.md#CourseCorrectionCalculationRequirement) CourseCorrectionCalculationRequirement | Test | Placeholder | — |
| <a id="vcflrR029"></a>**vc-flr-R029** | [FLR-R029](./05_apollo11_functional_requirements.md#CourseCorrectionExecutionRequirement) CourseCorrectionExecutionRequirement | Demo | Placeholder | — |
| <a id="vcflrR030"></a>**vc-flr-R030** | [FLR-R030](./05_apollo11_functional_requirements.md#CrewSystemMonitoringRequirement) CrewSystemMonitoringRequirement | Demo | Placeholder | — |
| <a id="vcflrR031"></a>**vc-flr-R031** | [FLR-R031](./05_apollo11_functional_requirements.md#GroundSystemMonitoringRequirement) GroundSystemMonitoringRequirement | Test | Placeholder | — |
| <a id="vcflrR032"></a>**vc-flr-R032** | [FLR-R032](./05_apollo11_functional_requirements.md#SpacecraftDataTransmissionRequirement) SpacecraftDataTransmissionRequirement | Test | Placeholder | — |
| <a id="vcflrR033"></a>**vc-flr-R033** | [FLR-R033](./05_apollo11_functional_requirements.md#SpacecraftDataReceptionRequirement) SpacecraftDataReceptionRequirement | Test | Placeholder | — |
| <a id="vcflrR034"></a>**vc-flr-R034** | [FLR-R034](./05_apollo11_functional_requirements.md#GroundTrackingRequirement) GroundTrackingRequirement | Test | Placeholder | — |
| <a id="vcflrR035"></a>**vc-flr-R035** | [FLR-R035](./05_apollo11_functional_requirements.md#GroundCommunicationRelayRequirement) GroundCommunicationRelayRequirement | Demo | Placeholder | — |
| <a id="vcflrR036"></a>**vc-flr-R036** | [FLR-R036](./05_apollo11_functional_requirements.md#CrewActivitySchedulingRequirement) CrewActivitySchedulingRequirement | Inspect | Placeholder | — |
| <a id="vcflrR037"></a>**vc-flr-R037** | [FLR-R037](./05_apollo11_functional_requirements.md#CrewRestProvisionRequirement) CrewRestProvisionRequirement | Demo | Placeholder | — |
| <a id="vcflrR038"></a>**vc-flr-R038** | [FLR-R038](./05_apollo11_functional_requirements.md#LoiThrustRequirement) LoiThrustRequirement | Analyze | Placeholder | — |
| <a id="vcflrR039"></a>**vc-flr-R039** | [FLR-R039](./05_apollo11_functional_requirements.md#LoiGuidanceRequirement) LoiGuidanceRequirement | Analyze | Placeholder | — |
| <a id="vcflrR040"></a>**vc-flr-R040** | [FLR-R040](./05_apollo11_functional_requirements.md#LanderSystemVerificationRequirement) LanderSystemVerificationRequirement | Demo | Placeholder | — |
| <a id="vcflrR041"></a>**vc-flr-R041** | [FLR-R041](./05_apollo11_functional_requirements.md#LanderInterfaceVerificationRequirement) LanderInterfaceVerificationRequirement | Demo | Placeholder | — |
| <a id="vcflrR042"></a>**vc-flr-R042** | [FLR-R042](./05_apollo11_functional_requirements.md#LanderCrewTransferRequirement) LanderCrewTransferRequirement | Demo | Placeholder | — |
| <a id="vcflrR043"></a>**vc-flr-R043** | [FLR-R043](./05_apollo11_functional_requirements.md#LanderConfigurationRequirement) LanderConfigurationRequirement | Demo | Placeholder | — |
| <a id="vcflrR044"></a>**vc-flr-R044** | [FLR-R044](./05_apollo11_functional_requirements.md#ModuleDisengagementRequirement) ModuleDisengagementRequirement | Test | Placeholder | — |
| <a id="vcflrR045"></a>**vc-flr-R045** | [FLR-R045](./05_apollo11_functional_requirements.md#ModuleSeparationManeuverRequirement) ModuleSeparationManeuverRequirement | Analyze | Placeholder | — |
| <a id="vcflrR046"></a>**vc-flr-R046** | [FLR-R046](./05_apollo11_functional_requirements.md#DescentPropulsionRequirement) DescentPropulsionRequirement | Test | Placeholder | — |
| <a id="vcflrR047"></a>**vc-flr-R047** | [FLR-R047](./05_apollo11_functional_requirements.md#DescentDataDisplayRequirement) DescentDataDisplayRequirement | Demo | Placeholder | — |
| <a id="vcflrR048"></a>**vc-flr-R048** | [FLR-R048](./05_apollo11_functional_requirements.md#DescentDataProcessingRequirement) DescentDataProcessingRequirement | Test | Placeholder | — |
| <a id="vcflrR049"></a>**vc-flr-R049** | [FLR-R049](./05_apollo11_functional_requirements.md#ManualAttitudeControlRequirement) ManualAttitudeControlRequirement | Demo | Placeholder | — |
| <a id="vcflrR050"></a>**vc-flr-R050** | [FLR-R050](./05_apollo11_functional_requirements.md#ManualPositionControlRequirement) ManualPositionControlRequirement | Demo | Placeholder | — |
| <a id="vcflrR051"></a>**vc-flr-R051** | [FLR-R051](./05_apollo11_functional_requirements.md#PostLandingSafingRequirement) PostLandingSafingRequirement | Demo | Placeholder | — |
| <a id="vcflrR052"></a>**vc-flr-R052** | [FLR-R052](./05_apollo11_functional_requirements.md#PostLandingVerificationRequirement) PostLandingVerificationRequirement | Demo | Placeholder | — |
| <a id="vcflrR053"></a>**vc-flr-R053** | [FLR-R053](./05_apollo11_functional_requirements.md#EgressPreparationRequirement) EgressPreparationRequirement | Demo | Placeholder | — |
| <a id="vcflrR054"></a>**vc-flr-R054** | [FLR-R054](./05_apollo11_functional_requirements.md#CabinDepressurizationRequirement) CabinDepressurizationRequirement | Test | Placeholder | — |
| <a id="vcflrR055"></a>**vc-flr-R055** | [FLR-R055](./05_apollo11_functional_requirements.md#SurfaceMobilityRequirement) SurfaceMobilityRequirement | Demo | Placeholder | — |
| <a id="vcflrR056"></a>**vc-flr-R056** | [FLR-R056](./05_apollo11_functional_requirements.md#SymbolicDeploymentRequirement) SymbolicDeploymentRequirement | Demo | Placeholder | — |
| <a id="vcflrR057"></a>**vc-flr-R057** | [FLR-R057](./05_apollo11_functional_requirements.md#SampleCollectionRequirement) SampleCollectionRequirement | Demo | Placeholder | — |
| <a id="vcflrR058"></a>**vc-flr-R058** | [FLR-R058](./05_apollo11_functional_requirements.md#SampleStorageRequirement) SampleStorageRequirement | Test | Placeholder | — |
| <a id="vcflrR059"></a>**vc-flr-R059** | [FLR-R059](./05_apollo11_functional_requirements.md#InstrumentDeploymentRequirement) InstrumentDeploymentRequirement | Demo | Placeholder | — |
| <a id="vcflrR060"></a>**vc-flr-R060** | [FLR-R060](./05_apollo11_functional_requirements.md#VisualTransmissionRequirement) VisualTransmissionRequirement | Demo | Placeholder | — |
| <a id="vcflrR061"></a>**vc-flr-R061** | [FLR-R061](./05_apollo11_functional_requirements.md#EvaIngressRequirement) EvaIngressRequirement | Demo | Placeholder | — |
| <a id="vcflrR062"></a>**vc-flr-R062** | [FLR-R062](./05_apollo11_functional_requirements.md#CabinRepressurizationRequirement) CabinRepressurizationRequirement | Test | Placeholder | — |
| <a id="vcflrR063"></a>**vc-flr-R063** | [FLR-R063](./05_apollo11_functional_requirements.md#SurfaceHabitationRequirement) SurfaceHabitationRequirement | Demo | Placeholder | — |
| <a id="vcflrR064"></a>**vc-flr-R064** | [FLR-R064](./05_apollo11_functional_requirements.md#SurfaceTimelineManagementRequirement) SurfaceTimelineManagementRequirement | Analyze | Placeholder | — |
| <a id="vcflrR065"></a>**vc-flr-R065** | [FLR-R065](./05_apollo11_functional_requirements.md#AscentThrustInitiationRequirement) AscentThrustInitiationRequirement | Test | Placeholder | — |
| <a id="vcflrR066"></a>**vc-flr-R066** | [FLR-R066](./05_apollo11_functional_requirements.md#AscentPropulsionRequirement) AscentPropulsionRequirement | Test | Placeholder | — |
| <a id="vcflrR067"></a>**vc-flr-R067** | [FLR-R067](./05_apollo11_functional_requirements.md#RendezvousCalculationRequirement) RendezvousCalculationRequirement | Test | Placeholder | — |
| <a id="vcflrR068"></a>**vc-flr-R068** | [FLR-R068](./05_apollo11_functional_requirements.md#RendezvousExecutionRequirement) RendezvousExecutionRequirement | Analyze | Placeholder | — |
| <a id="vcflrR069"></a>**vc-flr-R069** | [FLR-R069](./05_apollo11_functional_requirements.md#DockingApproachRequirement) DockingApproachRequirement | Demo | Placeholder | — |
| <a id="vcflrR070"></a>**vc-flr-R070** | [FLR-R070](./05_apollo11_functional_requirements.md#DockingLatchingRequirement) DockingLatchingRequirement | Test | Placeholder | — |
| <a id="vcflrR071"></a>**vc-flr-R071** | [FLR-R071](./05_apollo11_functional_requirements.md#IntervehicularCrewTransferRequirement) IntervehicularCrewTransferRequirement | Demo | Placeholder | — |
| <a id="vcflrR072"></a>**vc-flr-R072** | [FLR-R072](./05_apollo11_functional_requirements.md#IntervehicularSampleTransferRequirement) IntervehicularSampleTransferRequirement | Demo | Placeholder | — |
| <a id="vcflrR073"></a>**vc-flr-R073** | [FLR-R073](./05_apollo11_functional_requirements.md#AscentStageSeparationRequirement) AscentStageSeparationRequirement | Demo | Placeholder | — |
| <a id="vcflrR074"></a>**vc-flr-R074** | [FLR-R074](./05_apollo11_functional_requirements.md#AscentStageDisposalRequirement) AscentStageDisposalRequirement | Analyze | Placeholder | — |
| <a id="vcflrR075"></a>**vc-flr-R075** | [FLR-R075](./05_apollo11_functional_requirements.md#TeiPropulsionRequirement) TeiPropulsionRequirement | Analyze | Placeholder | — |
| <a id="vcflrR076"></a>**vc-flr-R076** | [FLR-R076](./05_apollo11_functional_requirements.md#ReentryConfigurationRequirement) ReentryConfigurationRequirement | Demo | Placeholder | — |
| <a id="vcflrR077"></a>**vc-flr-R077** | [FLR-R077](./05_apollo11_functional_requirements.md#ServiceModuleJettisonRequirement) ServiceModuleJettisonRequirement | Test | Placeholder | — |
| <a id="vcflrR078"></a>**vc-flr-R078** | [FLR-R078](./05_apollo11_functional_requirements.md#CleanSeparationRequirement) CleanSeparationRequirement | Analyze | Placeholder | — |
| <a id="vcflrR079"></a>**vc-flr-R079** | [FLR-R079](./05_apollo11_functional_requirements.md#ReentryGuidanceRequirement) ReentryGuidanceRequirement | Analyze | Placeholder | — |
| <a id="vcflrR080"></a>**vc-flr-R080** | [FLR-R080](./05_apollo11_functional_requirements.md#HeatDissipationRequirement) HeatDissipationRequirement | Analyze | Placeholder | — |
| <a id="vcflrR081"></a>**vc-flr-R081** | [FLR-R081](./05_apollo11_functional_requirements.md#DeceleratorDeploymentRequirement) DeceleratorDeploymentRequirement | Test | Placeholder | — |
| <a id="vcflrR082"></a>**vc-flr-R082** | [FLR-R082](./05_apollo11_functional_requirements.md#FinalVelocityRequirement) FinalVelocityRequirement | Test | Placeholder | — |
| <a id="vcflrR083"></a>**vc-flr-R083** | [FLR-R083](./05_apollo11_functional_requirements.md#WaterLandingRequirement) WaterLandingRequirement | Demo | Placeholder | — |
| <a id="vcflrR084"></a>**vc-flr-R084** | [FLR-R084](./05_apollo11_functional_requirements.md#PostLandingSystemsRequirement) PostLandingSystemsRequirement | Demo | Placeholder | — |
| <a id="vcflrR085"></a>**vc-flr-R085** | [FLR-R085](./05_apollo11_functional_requirements.md#CrewRecoveryRequirement) CrewRecoveryRequirement | Demo | Placeholder | — |
| <a id="vcflrR086"></a>**vc-flr-R086** | [FLR-R086](./05_apollo11_functional_requirements.md#VesselTransferRequirement) VesselTransferRequirement | Demo | Placeholder | — |
| <a id="vcflrR087"></a>**vc-flr-R087** | [FLR-R087](./05_apollo11_functional_requirements.md#QuarantineImplementationRequirement) QuarantineImplementationRequirement | Inspect | Placeholder | — |
| <a id="vcflrR088"></a>**vc-flr-R088** | [FLR-R088](./05_apollo11_functional_requirements.md#QuarantineHabitationRequirement) QuarantineHabitationRequirement | Inspect | Placeholder | — |
| <a id="vcflrR089"></a>**vc-flr-R089** | [FLR-R089](./05_apollo11_functional_requirements.md#SamplePreservationRequirement) SamplePreservationRequirement | Test | Placeholder | — |
| <a id="vcflrR090"></a>**vc-flr-R090** | [FLR-R090](./05_apollo11_functional_requirements.md#SampleTransportRequirement) SampleTransportRequirement | Demo | Placeholder | — |
| <a id="vcflrR091"></a>**vc-flr-R091** | [FLR-R091](./05_apollo11_functional_requirements.md#TGNCNavigationAccuracy) TGNCNavigationAccuracy | Analyze | Placeholder | — |
| <a id="vcflrR092"></a>**vc-flr-R092** | [FLR-R092](./05_apollo11_functional_requirements.md#ManualPilotingLogic) ManualPilotingLogic | Demo | Placeholder | — |
| <a id="vcflrR093"></a>**vc-flr-R093** | [FLR-R093](./05_apollo11_functional_requirements.md#SystemInterfaceCompatibility) SystemInterfaceCompatibility | Test | Placeholder | — |
| <a id="vcflrR094"></a>**vc-flr-R094** | [FLR-R094](./05_apollo11_functional_requirements.md#TrainingSimulatorHours) TrainingSimulatorHours | Inspect | Placeholder | — |
| <a id="vcflrR098"></a>**vc-flr-R098** | [FLR-R098](./05_apollo11_functional_requirements.md#LaunchVehicleAscentThrust) LaunchVehicleAscentThrust | Analyze | Placeholder | — |
| <a id="vcflrR101"></a>**vc-flr-R101** | [FLR-R101](./05_apollo11_functional_requirements.md#TouchdownEnergyDissipation) TouchdownEnergyDissipation | Test | Placeholder | — |
| <a id="vcflrR102"></a>**vc-flr-R102** | [FLR-R102](./05_apollo11_functional_requirements.md#AtmosphericScrubbingFunction) AtmosphericScrubbingFunction | Test | Placeholder | — |
| <a id="vcflrR103"></a>**vc-flr-R103** | [FLR-R103](./05_apollo11_functional_requirements.md#TelemetryStreamIntegrity) TelemetryStreamIntegrity | Test | Placeholder | — |
| <a id="vcflrR104"></a>**vc-flr-R104** | [FLR-R104](./05_apollo11_functional_requirements.md#EMUPressureMaintenance) EMUPressureMaintenance | Test | Placeholder | — |
| <a id="vcflrR105"></a>**vc-flr-R105** | [FLR-R105](./05_apollo11_functional_requirements.md#SoftwareMissionProficiency) SoftwareMissionProficiency | Test | Placeholder | — |
| <a id="vcflrR106"></a>**vc-flr-R106** | [FLR-R106](./05_apollo11_functional_requirements.md#SpaceEnvironmentResilience) SpaceEnvironmentResilience | Test | Placeholder | — |
| <a id="vcflrR107"></a>**vc-flr-R107** | [FLR-R107](./05_apollo11_functional_requirements.md#VisualDataCapture) VisualDataCapture | Demo | Placeholder | — |
| <a id="vcflrR108"></a>**vc-flr-R108** | [FLR-R108](./05_apollo11_functional_requirements.md#WasteContainmentFunction) WasteContainmentFunction | Demo | Placeholder | — |
| <a id="vcflrR109"></a>**vc-flr-R109** | [FLR-R109](./05_apollo11_functional_requirements.md#CrossVehicleAudioLink) CrossVehicleAudioLink | Test | Placeholder | — |
| <a id="vcflrR110"></a>**vc-flr-R110** | [FLR-R110](./05_apollo11_functional_requirements.md#ComponentFaultTolerance) ComponentFaultTolerance | Analyze | Placeholder | — |
| <a id="vcflrR111"></a>**vc-flr-R111** | [FLR-R111](./05_apollo11_functional_requirements.md#HumanMedicalSelfSufficiency) HumanMedicalSelfSufficiency | Inspect | Placeholder | — |
| <a id="vcflrR112"></a>**vc-flr-R112** | [FLR-R112](./05_apollo11_functional_requirements.md#DataRedundancyArchiving) DataRedundancyArchiving | Inspect | Placeholder | — |
| <a id="vcflrR113"></a>**vc-flr-R113** | [FLR-R113](./05_apollo11_functional_requirements.md#LaunchEscapeTowerJettisonRequirement) LaunchEscapeTowerJettisonRequirement | Demo | Executable | [TowerJettisonVerification](#TowerJettisonVerification) |
| <a id="vcflrR114"></a>**vc-flr-R114** | [FLR-R114](./05_apollo11_functional_requirements.md#AbortSequenceInitiationRequirement) AbortSequenceInitiationRequirement | Demo | Placeholder | — |
| <a id="vcflrR115"></a>**vc-flr-R115** | [FLR-R115](./05_apollo11_functional_requirements.md#AlarmDiagnosisAndRecoveryRequirement) AlarmDiagnosisAndRecoveryRequirement | Demo | Placeholder | — |
| <a id="vcflrR116"></a>**vc-flr-R116** | [FLR-R116](./05_apollo11_functional_requirements.md#TranslunarInjectionReadinessRequirement) TranslunarInjectionReadinessRequirement | Demo | Placeholder | — |
| <a id="vcflrR117"></a>**vc-flr-R117** | [FLR-R117](./05_apollo11_functional_requirements.md#NavigationStateUpdateRequirement) NavigationStateUpdateRequirement | Test | Placeholder | — |
| <a id="vcflrR119"></a>**vc-flr-R119** | [FLR-R119](./05_apollo11_functional_requirements.md#UpperStageDisposalRequirement) UpperStageDisposalRequirement | Analyze | Placeholder | — |
| <a id="vcflrR120"></a>**vc-flr-R120** | [FLR-R120](./05_apollo11_functional_requirements.md#DescentOrbitInsertionRequirement) DescentOrbitInsertionRequirement | Analyze | Placeholder | — |
| <a id="vcflrR121"></a>**vc-flr-R121** | [FLR-R121](./05_apollo11_functional_requirements.md#LandingRadarMeasurementRequirement) LandingRadarMeasurementRequirement | Test | Placeholder | — |
| <a id="vcflrR122"></a>**vc-flr-R122** | [FLR-R122](./05_apollo11_functional_requirements.md#LandingSiteSelectionRequirement) LandingSiteSelectionRequirement | Demo | Placeholder | — |
| <a id="vcflrR123"></a>**vc-flr-R123** | [FLR-R123](./05_apollo11_functional_requirements.md#TouchdownEngineShutdownRequirement) TouchdownEngineShutdownRequirement | Test | Placeholder | — |
| <a id="vcflrR124"></a>**vc-flr-R124** | [FLR-R124](./05_apollo11_functional_requirements.md#CabinEnvironmentControlRequirement) CabinEnvironmentControlRequirement | Test | Placeholder | — |
| <a id="vcflrR125"></a>**vc-flr-R125** | [FLR-R125](./05_apollo11_functional_requirements.md#ElectricalPowerSupplyRequirement) ElectricalPowerSupplyRequirement | Analyze | Placeholder | — |
| <a id="vcflrR126"></a>**vc-flr-R126** | [FLR-R126](./05_apollo11_functional_requirements.md#ThermalControlRequirement) ThermalControlRequirement | Analyze | Placeholder | — |
| <a id="vcflrR127"></a>**vc-flr-R127** | [FLR-R127](./05_apollo11_functional_requirements.md#InertialPlatformAlignmentRequirement) InertialPlatformAlignmentRequirement | Test | Placeholder | — |
| <a id="vcflrR129"></a>**vc-flr-R129** | [FLR-R129](./05_apollo11_functional_requirements.md#LunarOrbitCircularizationRequirement) LunarOrbitCircularizationRequirement | Analyze | Placeholder | — |
| <a id="vcflrR130"></a>**vc-flr-R130** | [FLR-R130](./05_apollo11_functional_requirements.md#ScientificDataReturnRequirement) ScientificDataReturnRequirement | Demo | Placeholder | — |


## 5. Cases for the Technical Requirements (CLR)

| Case | Verifies | Method | Kind | Case definition |
|------|----------|--------|------|-----------------|
| <a id="vcclrR001"></a>**vc-clr-R001** | [CLR-R001](./08_apollo11_technical_requirements.md#SICEngineConfiguration) SICEngineConfiguration | Analyze | Executable | [SicEngineConfigurationVerification](#SicEngineConfigurationVerification) |
| <a id="vcclrR002"></a>**vc-clr-R002** | [CLR-R002](./08_apollo11_technical_requirements.md#SICPropellantCompatibility) SICPropellantCompatibility | Inspect | Placeholder | — |
| <a id="vcclrR003"></a>**vc-clr-R003** | [CLR-R003](./08_apollo11_technical_requirements.md#SICGimbalCapability) SICGimbalCapability | Demo | Placeholder | — |
| <a id="vcclrR026"></a>**vc-clr-R026** | [CLR-R026](./08_apollo11_technical_requirements.md#SICSeparationSystem) SICSeparationSystem | Inspect | Placeholder | — |
| <a id="vcclrR004"></a>**vc-clr-R004** | [CLR-R004](./08_apollo11_technical_requirements.md#SIIEngineConfiguration) SIIEngineConfiguration | Analyze | Executable | [SiiEngineConfigurationVerification](#SiiEngineConfigurationVerification) |
| <a id="vcclrR005"></a>**vc-clr-R005** | [CLR-R005](./08_apollo11_technical_requirements.md#SIIPropellantType) SIIPropellantType | Inspect | Placeholder | — |
| <a id="vcclrR027"></a>**vc-clr-R027** | [CLR-R027](./08_apollo11_technical_requirements.md#SIIStructuralIntegrity) SIIStructuralIntegrity | Analyze | Placeholder | — |
| <a id="vcclrR006"></a>**vc-clr-R006** | [CLR-R006](./08_apollo11_technical_requirements.md#SIVBEngineConfiguration) SIVBEngineConfiguration | Inspect | Executable | [SivbEngineConfigurationVerification](#SivbEngineConfigurationVerification) |
| <a id="vcclrR007"></a>**vc-clr-R007** | [CLR-R007](./08_apollo11_technical_requirements.md#SIVBRestartCapability) SIVBRestartCapability | Analyze | Executable | [SivbRestartVerification](#SivbRestartVerification) |
| <a id="vcclrR028"></a>**vc-clr-R028** | [CLR-R028](./08_apollo11_technical_requirements.md#SIVBAttitudeControlSystem) SIVBAttitudeControlSystem | Demo | Placeholder | — |
| <a id="vcclrR008"></a>**vc-clr-R008** | [CLR-R008](./08_apollo11_technical_requirements.md#IUGuidanceComputer) IUGuidanceComputer | Inspect | Executable | [InstrumentUnitComputerVerification](#InstrumentUnitComputerVerification) |
| <a id="vcclrR009"></a>**vc-clr-R009** | [CLR-R009](./08_apollo11_technical_requirements.md#IUCommandAuthority) IUCommandAuthority | Analyze | Executable | [IuCommandAuthorityVerification](#IuCommandAuthorityVerification) |
| <a id="vcclrR029"></a>**vc-clr-R029** | [CLR-R029](./08_apollo11_technical_requirements.md#IUTelemetrySystem) IUTelemetrySystem | Test | Placeholder | — |
| <a id="vcclrR010"></a>**vc-clr-R010** | [CLR-R010](./08_apollo11_technical_requirements.md#LESPropulsionType) LESPropulsionType | Inspect | Placeholder | — |
| <a id="vcclrR011"></a>**vc-clr-R011** | [CLR-R011](./08_apollo11_technical_requirements.md#LESJettisonCapability) LESJettisonCapability | Analyze | Executable | [LesJettisonVerification](#LesJettisonVerification) |
| <a id="vcclrR012"></a>**vc-clr-R012** | [CLR-R012](./08_apollo11_technical_requirements.md#CMHabitableVolume) CMHabitableVolume | Inspect | Placeholder | — |
| <a id="vcclrR013"></a>**vc-clr-R013** | [CLR-R013](./08_apollo11_technical_requirements.md#CMHeatShield) CMHeatShield | Analyze | Placeholder | — |
| <a id="vcclrR014"></a>**vc-clr-R014** | [CLR-R014](./08_apollo11_technical_requirements.md#CMParachuteSystem) CMParachuteSystem | Test | Placeholder | — |
| <a id="vcclrR030"></a>**vc-clr-R030** | [CLR-R030](./08_apollo11_technical_requirements.md#CMDockingMechanism) CMDockingMechanism | Analyze | Executable | [DockingTranspositionVerification](#DockingTranspositionVerification) |
| <a id="vcclrR015"></a>**vc-clr-R015** | [CLR-R015](./08_apollo11_technical_requirements.md#SMMainPropulsion) SMMainPropulsion | Test | Placeholder | — |
| <a id="vcclrR016"></a>**vc-clr-R016** | [CLR-R016](./08_apollo11_technical_requirements.md#SMAttitudeControl) SMAttitudeControl | Demo | Placeholder | — |
| <a id="vcclrR017"></a>**vc-clr-R017** | [CLR-R017](./08_apollo11_technical_requirements.md#SMPowerGeneration) SMPowerGeneration | Analyze | Executable | [CsmPowerSourceVerification](#CsmPowerSourceVerification) |
| <a id="vcclrR031"></a>**vc-clr-R031** | [CLR-R031](./08_apollo11_technical_requirements.md#SMThermalControlSystem) SMThermalControlSystem | Inspect | Placeholder | — |
| <a id="vcclrR018"></a>**vc-clr-R018** | [CLR-R018](./08_apollo11_technical_requirements.md#LMDSThrottleableEngine) LMDSThrottleableEngine | Test | Placeholder | — |
| <a id="vcclrR019"></a>**vc-clr-R019** | [CLR-R019](./08_apollo11_technical_requirements.md#LMDSLandingGear) LMDSLandingGear | Test | Placeholder | — |
| <a id="vcclrR032"></a>**vc-clr-R032** | [CLR-R032](./08_apollo11_technical_requirements.md#LMDSLaunchPlatform) LMDSLaunchPlatform | Analyze | Placeholder | — |
| <a id="vcclrR020"></a>**vc-clr-R020** | [CLR-R020](./08_apollo11_technical_requirements.md#LMASAscentEngine) LMASAscentEngine | Test | Placeholder | — |
| <a id="vcclrR021"></a>**vc-clr-R021** | [CLR-R021](./08_apollo11_technical_requirements.md#LMASCrewCabin) LMASCrewCabin | Inspect | Placeholder | — |
| <a id="vcclrR033"></a>**vc-clr-R033** | [CLR-R033](./08_apollo11_technical_requirements.md#LMASRendezvousRadar) LMASRendezvousRadar | Inspect | Placeholder | — |
| <a id="vcclrR022"></a>**vc-clr-R022** | [CLR-R022](./08_apollo11_technical_requirements.md#PSAPressureContainment) PSAPressureContainment | Test | Placeholder | — |
| <a id="vcclrR023"></a>**vc-clr-R023** | [CLR-R023](./08_apollo11_technical_requirements.md#PSAMobility) PSAMobility | Demo | Placeholder | — |
| <a id="vcclrR034"></a>**vc-clr-R034** | [CLR-R034](./08_apollo11_technical_requirements.md#PSAHelmetVisibility) PSAHelmetVisibility | Inspect | Placeholder | — |
| <a id="vcclrR024"></a>**vc-clr-R024** | [CLR-R024](./08_apollo11_technical_requirements.md#PLSSOxygenSupply) PLSSOxygenSupply | Test | Placeholder | — |
| <a id="vcclrR025"></a>**vc-clr-R025** | [CLR-R025](./08_apollo11_technical_requirements.md#PLSSContaminantRemoval) PLSSContaminantRemoval | Test | Placeholder | — |
| <a id="vcclrR035"></a>**vc-clr-R035** | [CLR-R035](./08_apollo11_technical_requirements.md#PLSSCoolingSystem) PLSSCoolingSystem | Test | Placeholder | — |
| <a id="vcclrR036"></a>**vc-clr-R036** | [CLR-R036](./08_apollo11_technical_requirements.md#StagingInterfaceLoadTransfer) StagingInterfaceLoadTransfer | Analyze | Placeholder | — |
| <a id="vcclrR037"></a>**vc-clr-R037** | [CLR-R037](./08_apollo11_technical_requirements.md#StagingInterfaceCleanSeparation) StagingInterfaceCleanSeparation | Analyze | Placeholder | — |
| <a id="vcclrR038"></a>**vc-clr-R038** | [CLR-R038](./08_apollo11_technical_requirements.md#GuidanceInterfaceCommandIntegrity) GuidanceInterfaceCommandIntegrity | Test | Placeholder | — |
| <a id="vcclrR039"></a>**vc-clr-R039** | [CLR-R039](./08_apollo11_technical_requirements.md#GuidanceInterfaceTelemetryLatency) GuidanceInterfaceTelemetryLatency | Analyze | Executable | [GuidanceTelemetryLatencyVerification](#GuidanceTelemetryLatencyVerification) |
| <a id="vcclrR040"></a>**vc-clr-R040** | [CLR-R040](./08_apollo11_technical_requirements.md#CSMInterfacePowerTransfer) CSMInterfacePowerTransfer | Analyze | Executable | [CsmPowerTransferVerification](#CsmPowerTransferVerification) |
| <a id="vcclrR041"></a>**vc-clr-R041** | [CLR-R041](./08_apollo11_technical_requirements.md#CSMInterfaceLifeSupportIntegrity) CSMInterfaceLifeSupportIntegrity | Test | Placeholder | — |
| <a id="vcclrR042"></a>**vc-clr-R042** | [CLR-R042](./08_apollo11_technical_requirements.md#DockingInterfaceStructuralRigidity) DockingInterfaceStructuralRigidity | Analyze | Placeholder | — |
| <a id="vcclrR043"></a>**vc-clr-R043** | [CLR-R043](./08_apollo11_technical_requirements.md#DockingInterfacePressurizedSeal) DockingInterfacePressurizedSeal | Test | Placeholder | — |
| <a id="vcclrR044"></a>**vc-clr-R044** | [CLR-R044](./08_apollo11_technical_requirements.md#LMStagingInterfaceSeparation) LMStagingInterfaceSeparation | Test | Placeholder | — |
| <a id="vcclrR045"></a>**vc-clr-R045** | [CLR-R045](./08_apollo11_technical_requirements.md#EVAInterfaceSecureConnection) EVAInterfaceSecureConnection | Demo | Placeholder | — |
| <a id="vcclrR046"></a>**vc-clr-R046** | [CLR-R046](./08_apollo11_technical_requirements.md#LVPayloadInterfaceStructural) LVPayloadInterfaceStructural | Analyze | Placeholder | — |
| <a id="vcclrR047"></a>**vc-clr-R047** | [CLR-R047](./08_apollo11_technical_requirements.md#SLAPanelJettisonLMRelease) SLAPanelJettisonLMRelease | Test | Placeholder | — |
| <a id="vcclrR048"></a>**vc-clr-R048** | [CLR-R048](./08_apollo11_technical_requirements.md#LESInterfaceStructuralIntegrity) LESInterfaceStructuralIntegrity | Analyze | Placeholder | — |
| <a id="vcclrR049"></a>**vc-clr-R049** | [CLR-R049](./08_apollo11_technical_requirements.md#LESInterfaceCommandReliability) LESInterfaceCommandReliability | Test | Placeholder | — |
| <a id="vcclrR050"></a>**vc-clr-R050** | [CLR-R050](./08_apollo11_technical_requirements.md#LMDSVelocityLimits) LMDSVelocityLimits | Analyze | Placeholder | — |
| <a id="vcclrR051"></a>**vc-clr-R051** | [CLR-R051](./08_apollo11_technical_requirements.md#CabinEnvironmentalControlRequirement) CabinEnvironmentalControlRequirement | Test | Placeholder | — |
| <a id="vcclrR052"></a>**vc-clr-R052** | [CLR-R052](./08_apollo11_technical_requirements.md#GNCGuidancePrecision) GNCGuidancePrecision | Analyze | Placeholder | — |
| <a id="vcclrR053"></a>**vc-clr-R053** | [CLR-R053](./08_apollo11_technical_requirements.md#RCSControlStability) RCSControlStability | Test | Placeholder | — |
| <a id="vcclrR054"></a>**vc-clr-R054** | [CLR-R054](./08_apollo11_technical_requirements.md#LMDSRadarPrecision) LMDSRadarPrecision | Test | Placeholder | — |
| <a id="vcclrR056"></a>**vc-clr-R056** | [CLR-R056](./08_apollo11_technical_requirements.md#SPSIgnitionReliability) SPSIgnitionReliability | Analyze | Placeholder | — |
| <a id="vcclrR057"></a>**vc-clr-R057** | [CLR-R057](./08_apollo11_technical_requirements.md#DPSThrottlingRange) DPSThrottlingRange | Analyze | Executable | [DpsThrottleRangeVerification](#DpsThrottleRangeVerification) |
| <a id="vcclrR058"></a>**vc-clr-R058** | [CLR-R058](./08_apollo11_technical_requirements.md#LMASBurnDuration) LMASBurnDuration | Test | Placeholder | — |
| <a id="vcclrR060"></a>**vc-clr-R060** | [CLR-R060](./08_apollo11_technical_requirements.md#CMHeatShieldThermalPerf) CMHeatShieldThermalPerf | Analyze | Placeholder | — |
| <a id="vcclrR067"></a>**vc-clr-R067** | [CLR-R067](./08_apollo11_technical_requirements.md#CommVideoBandwidth) CommVideoBandwidth | Test | Placeholder | — |
| <a id="vcclrR068"></a>**vc-clr-R068** | [CLR-R068](./08_apollo11_technical_requirements.md#EMUPressureContainment) EMUPressureContainment | Test | Placeholder | — |
| <a id="vcclrR069"></a>**vc-clr-R069** | [CLR-R069](./08_apollo11_technical_requirements.md#EASEPOperationalDuration) EASEPOperationalDuration | Analyze | Placeholder | — |
| <a id="vcclrR071"></a>**vc-clr-R071** | [CLR-R071](./08_apollo11_technical_requirements.md#FlightSoftwareDefectRate) FlightSoftwareDefectRate | Test | Placeholder | — |
| <a id="vcclrR073"></a>**vc-clr-R073** | [CLR-R073](./08_apollo11_technical_requirements.md#MaterialVacuumResistance) MaterialVacuumResistance | Test | Placeholder | — |
| <a id="vcclrR075"></a>**vc-clr-R075** | [CLR-R075](./08_apollo11_technical_requirements.md#ImageResolutionStandard) ImageResolutionStandard | Inspect | Placeholder | — |
| <a id="vcclrR076"></a>**vc-clr-R076** | [CLR-R076](./08_apollo11_technical_requirements.md#WasteStorageVolume) WasteStorageVolume | Inspect | Placeholder | — |
| <a id="vcclrR077"></a>**vc-clr-R077** | [CLR-R077](./08_apollo11_technical_requirements.md#VHFLinkFrequencyBand) VHFLinkFrequencyBand | Test | Placeholder | — |
| <a id="vcclrR078"></a>**vc-clr-R078** | [CLR-R078](./08_apollo11_technical_requirements.md#SystemRedundancyMapping) SystemRedundancyMapping | Test | Placeholder | — |
| <a id="vcclrR079"></a>**vc-clr-R079** | [CLR-R079](./08_apollo11_technical_requirements.md#MedicalKitSpecification) MedicalKitSpecification | Inspect | Placeholder | — |
| <a id="vcclrR080"></a>**vc-clr-R080** | [CLR-R080](./08_apollo11_technical_requirements.md#GroundArchivalProtocol) GroundArchivalProtocol | Test | Placeholder | — |
| <a id="vcclrR081"></a>**vc-clr-R081** | [CLR-R081](./08_apollo11_technical_requirements.md#CrewSeatLoadFactor) CrewSeatLoadFactor | Test | Placeholder | — |
| <a id="vcclrR082"></a>**vc-clr-R082** | [CLR-R082](./08_apollo11_technical_requirements.md#LaunchAbortThresholds) LaunchAbortThresholds | Test | Placeholder | — |
| <a id="vcclrR083"></a>**vc-clr-R083** | [CLR-R083](./08_apollo11_technical_requirements.md#SeparationTimerPrecision) SeparationTimerPrecision | Test | Placeholder | — |
| <a id="vcclrR084"></a>**vc-clr-R084** | [CLR-R084](./08_apollo11_technical_requirements.md#CabinPressureHold) CabinPressureHold | Test | Placeholder | — |
| <a id="vcclrR085"></a>**vc-clr-R085** | [CLR-R085](./08_apollo11_technical_requirements.md#TimingSynchError) TimingSynchError | Test | Placeholder | — |
| <a id="vcclrR086"></a>**vc-clr-R086** | [CLR-R086](./08_apollo11_technical_requirements.md#EngineStartLatency) EngineStartLatency | Test | Placeholder | — |
| <a id="vcclrR087"></a>**vc-clr-R087** | [CLR-R087](./08_apollo11_technical_requirements.md#StagingShockLimit) StagingShockLimit | Test | Placeholder | — |
| <a id="vcclrR088"></a>**vc-clr-R088** | [CLR-R088](./08_apollo11_technical_requirements.md#CutoffDeltaVError) CutoffDeltaVError | Analyze | Placeholder | — |
| <a id="vcclrR089"></a>**vc-clr-R089** | [CLR-R089](./08_apollo11_technical_requirements.md#CockpitDisplayRefresh) CockpitDisplayRefresh | Test | Placeholder | — |
| <a id="vcclrR090"></a>**vc-clr-R090** | [CLR-R090](./08_apollo11_technical_requirements.md#TelemetrySamplingRate) TelemetrySamplingRate | Test | Placeholder | — |
| <a id="vcclrR091"></a>**vc-clr-R091** | [CLR-R091](./08_apollo11_technical_requirements.md#PostTliSeparationVelocity) PostTliSeparationVelocity | Analyze | Placeholder | — |
| <a id="vcclrR092"></a>**vc-clr-R092** | [CLR-R092](./08_apollo11_technical_requirements.md#SlaSeparationVelocity) SlaSeparationVelocity | Test | Placeholder | — |
| <a id="vcclrR093"></a>**vc-clr-R093** | [CLR-R093](./08_apollo11_technical_requirements.md#TranspositionManeuverRate) TranspositionManeuverRate | Analyze | Placeholder | — |
| <a id="vcclrR094"></a>**vc-clr-R094** | [CLR-R094](./08_apollo11_technical_requirements.md#SextantAngularAccuracy) SextantAngularAccuracy | Test | Placeholder | — |
| <a id="vcclrR095"></a>**vc-clr-R095** | [CLR-R095](./08_apollo11_technical_requirements.md#StateVectorIntegrationLatency) StateVectorIntegrationLatency | Test | Placeholder | — |
| <a id="vcclrR096"></a>**vc-clr-R096** | [CLR-R096](./08_apollo11_technical_requirements.md#CommandTurnaroundLatency) CommandTurnaroundLatency | Test | Placeholder | — |
| <a id="vcclrR097"></a>**vc-clr-R097** | [CLR-R097](./08_apollo11_technical_requirements.md#GroundStationSensitivity) GroundStationSensitivity | Test | Placeholder | — |
| <a id="vcclrR098"></a>**vc-clr-R098** | [CLR-R098](./08_apollo11_technical_requirements.md#RelayNetworkBitErrorRate) RelayNetworkBitErrorRate | Test | Placeholder | — |
| <a id="vcclrR099"></a>**vc-clr-R099** | [CLR-R099](./08_apollo11_technical_requirements.md#TimelineDriftAlert) TimelineDriftAlert | Demo | Placeholder | — |
| <a id="vcclrR100"></a>**vc-clr-R100** | [CLR-R100](./08_apollo11_technical_requirements.md#SleepAcousticLimit) SleepAcousticLimit | Test | Placeholder | — |
| <a id="vcclrR101"></a>**vc-clr-R101** | [CLR-R101](./08_apollo11_technical_requirements.md#TargetOrbitPerigee) TargetOrbitPerigee | Analyze | Placeholder | — |
| <a id="vcclrR102"></a>**vc-clr-R102** | [CLR-R102](./08_apollo11_technical_requirements.md#HatchClearanceDimensions) HatchClearanceDimensions | Inspect | Placeholder | — |
| <a id="vcclrR103"></a>**vc-clr-R103** | [CLR-R103](./08_apollo11_technical_requirements.md#LmComputerAlignmentTime) LmComputerAlignmentTime | Demo | Placeholder | — |
| <a id="vcclrR104"></a>**vc-clr-R104** | [CLR-R104](./08_apollo11_technical_requirements.md#DockingLatchTorqueThreshold) DockingLatchTorqueThreshold | Test | Placeholder | — |
| <a id="vcclrR105"></a>**vc-clr-R105** | [CLR-R105](./08_apollo11_technical_requirements.md#UndockingSeparationVelocity) UndockingSeparationVelocity | Test | Placeholder | — |
| <a id="vcclrR106"></a>**vc-clr-R106** | [CLR-R106](./08_apollo11_technical_requirements.md#DskyDisplayBrightness) DskyDisplayBrightness | Test | Placeholder | — |
| <a id="vcclrR107"></a>**vc-clr-R107** | [CLR-R107](./08_apollo11_technical_requirements.md#LandingRadarLockTime) LandingRadarLockTime | Test | Placeholder | — |
| <a id="vcclrR108"></a>**vc-clr-R108** | [CLR-R108](./08_apollo11_technical_requirements.md#PostLandingSafeTime) PostLandingSafeTime | Demo | Placeholder | — |
| <a id="vcclrR109"></a>**vc-clr-R109** | [CLR-R109](./08_apollo11_technical_requirements.md#LmCabinIntegrityLeakRate) LmCabinIntegrityLeakRate | Test | Placeholder | — |
| <a id="vcclrR110"></a>**vc-clr-R110** | [CLR-R110](./08_apollo11_technical_requirements.md#SymbolicMountRigidity) SymbolicMountRigidity | Test | Placeholder | — |
| <a id="vcclrR111"></a>**vc-clr-R111** | [CLR-R111](./08_apollo11_technical_requirements.md#SampleToolMechanicalAdvantage) SampleToolMechanicalAdvantage | Inspect | Placeholder | — |
| <a id="vcclrR112"></a>**vc-clr-R112** | [CLR-R112](./08_apollo11_technical_requirements.md#EasepThermalInsulation) EasepThermalInsulation | Inspect | Placeholder | — |
| <a id="vcclrR113"></a>**vc-clr-R113** | [CLR-R113](./08_apollo11_technical_requirements.md#EvaCommunicationRange) EvaCommunicationRange | Test | Placeholder | — |
| <a id="vcclrR114"></a>**vc-clr-R114** | [CLR-R114](./08_apollo11_technical_requirements.md#SurfaceTimelineSync) SurfaceTimelineSync | Test | Placeholder | — |
| <a id="vcclrR115"></a>**vc-clr-R115** | [CLR-R115](./08_apollo11_technical_requirements.md#LmAscentDeltaVMinimum) LmAscentDeltaVMinimum | Analyze | Executable | [LmAscentDeltaVVerification](#LmAscentDeltaVVerification) |
| <a id="vcclrR116"></a>**vc-clr-R116** | [CLR-R116](./08_apollo11_technical_requirements.md#RendezvousOrbitTarget) RendezvousOrbitTarget | Analyze | Placeholder | — |
| <a id="vcclrR117"></a>**vc-clr-R117** | [CLR-R117](./08_apollo11_technical_requirements.md#ReentryFlightPathAngle) ReentryFlightPathAngle | Analyze | Placeholder | — |
| <a id="vcclrR118"></a>**vc-clr-R118** | [CLR-R118](./08_apollo11_technical_requirements.md#FlightSoftwareMemoryFit) FlightSoftwareMemoryFit | Analyze | Executable | [FlightSoftwareMemoryFitVerification](#FlightSoftwareMemoryFitVerification) |
| <a id="vcclrR119"></a>**vc-clr-R119** | [CLR-R119](./08_apollo11_technical_requirements.md#ExecutiveOverloadAlarm) ExecutiveOverloadAlarm | Analyze | Executable | [ExecutiveOverloadAlarmVerification](#ExecutiveOverloadAlarmVerification) |
| <a id="vcclrR120"></a>**vc-clr-R120** | [CLR-R120](./08_apollo11_technical_requirements.md#RestartProtection) RestartProtection | Demo | Placeholder | — |
| <a id="vcclrR055"></a>**vc-clr-R055** | [CLR-R055](./08_apollo11_technical_requirements.md#SICThrustMagnitude) SICThrustMagnitude | Analyze | Executable | [SicLiftoffThrustVerification](#SicLiftoffThrustVerification) |
| <a id="vcclrR059"></a>**vc-clr-R059** | [CLR-R059](./08_apollo11_technical_requirements.md#PrimaryStructureLoadLimit) PrimaryStructureLoadLimit | Analyze | Placeholder | — |
| <a id="vcclrR061"></a>**vc-clr-R061** | [CLR-R061](./08_apollo11_technical_requirements.md#PyrotechnicInitiationReliability) PyrotechnicInitiationReliability | Analyze | Placeholder | — |
| <a id="vcclrR062"></a>**vc-clr-R062** | [CLR-R062](./08_apollo11_technical_requirements.md#DockingMechanismReliability) DockingMechanismReliability | Analyze | Placeholder | — |
| <a id="vcclrR063"></a>**vc-clr-R063** | [CLR-R063](./08_apollo11_technical_requirements.md#LMDSLandingGearEnergy) LMDSLandingGearEnergy | Test | Placeholder | — |
| <a id="vcclrR064"></a>**vc-clr-R064** | [CLR-R064](./08_apollo11_technical_requirements.md#ECSWaterSupplyRate) ECSWaterSupplyRate | Test | Placeholder | — |
| <a id="vcclrR065"></a>**vc-clr-R065** | [CLR-R065](./08_apollo11_technical_requirements.md#ECSFilterEfficiency) ECSFilterEfficiency | Test | Placeholder | — |
| <a id="vcclrR066"></a>**vc-clr-R066** | [CLR-R066](./08_apollo11_technical_requirements.md#DataHandlingIntegrity) DataHandlingIntegrity | Test | Placeholder | — |
| <a id="vcclrR070"></a>**vc-clr-R070** | [CLR-R070](./08_apollo11_technical_requirements.md#MissionSystemReliability) MissionSystemReliability | Analyze | Executable | [MissionSystemReliabilityVerification](#MissionSystemReliabilityVerification) |
| <a id="vcclrR072"></a>**vc-clr-R072** | [CLR-R072](./08_apollo11_technical_requirements.md#ComponentAcceptanceRate) ComponentAcceptanceRate | Inspect | Placeholder | — |
| <a id="vcclrR074"></a>**vc-clr-R074** | [CLR-R074](./08_apollo11_technical_requirements.md#ElectronicEMIImmunity) ElectronicEMIImmunity | Test | Placeholder | — |


## 6. Cases without a Requirement

Every case verifies at least one requirement of the three levels.


## 7. Executable Case Definitions

An executable case is typed by one of these case definitions. The documentation of a definition gives the expected values and the source of the values.

| Case definition | Method | Cases | Description |
|-----------------|--------|-------|-------------|
| <a id="FirstStageIgnitionSequenceVerification"></a>**FirstStageIgnitionSequenceVerification** | Demo | 1 | This case checks the end of the countdown and the ignition of the first stage. The sequencer sends the ignition command to the S-IC. Then it sends the release command at liftoff. The S-IC enters the states IgnitionSequence and Mainstage in this order, and its engine is on. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: ignition command at GET -8.9 s (state doc of the sequencer) and liftoff at GET 0 s (snapshot atT0 of the execution package). The case covers only the last 8.9 s of the countdown, because the model has no pre-launch checks. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="SecondStageIgnitionVerification"></a>**SecondStageIgnitionVerification** | Demo | 1 | This case checks that the second stage ignites after the separation of the first stage. The S-IC must enter the state Separated before the S-II enters the state Mainstage. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: separation command at GET 162.3 s (state doc of the sequencer, Saturn V Step-by-Step) and S-II ignition at GET 163.0 s (snapshot atSIIIgnition of the execution package). The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="ThirdStageBurnVerification"></a>**ThirdStageBurnVerification** | Demo | 1 | This case checks the first burn of the third stage. The S-IVB must enter the state FirstBurn with the engine on. It must enter the state Coast after the cutoff command, with the engine off and no thrust. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: ignition command at GET 552.2 s (state doc of the sequencer, Chariots for Apollo) and cutoff at GET 699.3 s (snapshot atParkingOrbitInsertion of the execution package). The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="StageSeparationCommandVerification"></a>**StageSeparationCommandVerification** | Demo | 1 | This case checks the separation of the spent stages. The sequencer sends the separation command at a fixed point of the ascent profile. The stage must enter the state OutboardCutoff before it enters the state Separated. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events. The S-IC outboard cutoff is at GET 161.7 s and the S-II outboard cutoff is at GET 548.3 s (state docs of the sequencer, Chariots for Apollo). The first separation command is at GET 162.3 s (state doc, Saturn V Step-by-Step). The second separation command is at GET 549 s (snapshot atSIISeparation of the execution package). The model has no interstage. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="TranslunarInjectionBurnVerification"></a>**TranslunarInjectionBurnVerification** | Demo | 1 | This case checks the translunar injection burn of the third stage. The S-IVB must go through the states RestartPrep, Chilldown and Ullage before it enters the state TLIBurn with the engine on. It must enter the state Safed at the cutoff. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events. Restart preparation is at GET 9278.2 s, chilldown is at GET 9527.2 s and ullage ignition is at GET 9774.5 s (state docs of the sequencer, Saturn V Step-by-Step). TLI ignition is at GET 9856.2 s (snapshot atTLI of the execution package). TLI cutoff is at GET 10203.1 s (snapshot atTLIComplete of the execution package). The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="TranspositionDockingVerification"></a>**TranspositionDockingVerification** | Demo | 1 | This case checks the transposition, the docking and the extraction after the translunar injection. The Command and Service Module must enter the states Separated, Docked and Extracted in this order. The time between separation and docking is the transposition time. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected values are the clock values of the events: CSM separation at GET 11824.6 s, docking at GET 12243.1 s and extraction at GET 15419.1 s (snapshots atCSMSeparation, atCSMLMDocking and atExtractionComplete of the execution package). The expected transposition time is 418.5 s, the difference of the first two values. The model has no thrusters and no relative motion. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="TowerJettisonVerification"></a>**TowerJettisonVerification** | Demo | 1 | This case checks the jettison of the launch escape tower. The sequencer sends the jettison command after the ignition of the second stage. The launch escape system must enter the state Jettisoned at the same clock. The clock of the state machines is the ground elapsed time (GET) plus 8.9 s. The expected value is the clock value of the event: tower jettison at GET 197.9 s (snapshot atLaunchEscapeTowerJettison of the execution package, state doc of the sequencer). The model has no crew behavior: the sequencer sends the command in place of the crew. The observed values must come from a run of the state machines. The values in the usage are the planned values of the documented flight. |
| <a id="CommunicationsUptimeVerification"></a>**CommunicationsUptimeVerification** | Analyze | 1 | This case checks the communications availability analysis of the Apollo 11 mission against the expected values of an independent calculation. The expected values use the two blackout durations of the analysis, which are postulated values. The expected result meets the limits of the requirement (uptime of at least 95 percent, no blackout of more than 10 minutes). The result is not history. |
| <a id="LandingAccuracyVerification"></a>**LandingAccuracyVerification** | Analyze | 1 | This case checks the landing accuracy analysis of the Apollo 11 mission against the expected value of an independent calculation: the root sum square of the three position errors. The navigation error and the guidance dispersion of the analysis are postulated values. The expected deviation meets the limit of 1000 m of the requirement. The analysis has no touchdown speeds, so this case does not check the speed limits of the requirement. The result is not history. |
| <a id="PowerReserveVerification"></a>**PowerReserveVerification** | Analyze | 1 | This case checks the power and energy analysis of the Apollo 11 mission against the expected values of an independent calculation. The load and generation values of the model are postulated values. The expected reserve of the CSM is 20 percent of the load. This is below the 25 percent of the requirement. The postulated values of the model thus do not meet the requirement. The case states this expected result. The result is not history. |
| <a id="PhaseReliabilityVerification"></a>**PhaseReliabilityVerification** | Analyze | 1 | This case checks the reliability analysis per phase of the Apollo 11 mission against the expected values of an independent calculation. The failure rates of the model are postulated values. The requirement has no number, so the case has no limit value. The result is not history. |
| <a id="SicEngineConfigurationVerification"></a>**SicEngineConfigurationVerification** | Analyze | 1 | The case checks the engine count of the S-IC and the thrust of the S-IC in two states of its state machine. The expected thrust values are five times and four times the sea-level thrust of one F-1 engine (6770 kN, NASA data). The observed values must come from a run of the state machine. In the usage, the observed values are the values of the model. |
| <a id="SiiEngineConfigurationVerification"></a>**SiiEngineConfigurationVerification** | Analyze | 1 | The case checks the engine count of the S-II and the thrust of the S-II in two states of its state machine. The expected thrust values are five times and four times the vacuum thrust of one J-2 engine (1033 kN, NASA data). The observed values must come from a run of the state machine. In the usage, the observed values are the values of the model. |
| <a id="SivbEngineConfigurationVerification"></a>**SivbEngineConfigurationVerification** | Inspect | 1 | The case checks that the S-IVB has one engine. The expected count comes from the requirement. |
| <a id="SivbRestartVerification"></a>**SivbRestartVerification** | Analyze | 1 | The case checks the state order and the state entry clock values of the S-IVB from the first burn to the end of the burn after the restart. The expected values come from the event times of the launch (SBS, CH and the Execution package) and the sequencer of the instrument unit. The case also checks the thrust of the second burn, which is the vacuum thrust of one J-2 engine (1033 kN, NASA data). The restart sequence is the states RestartPrep, Chilldown, Ullage and TLIBurn. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. |
| <a id="InstrumentUnitComputerVerification"></a>**InstrumentUnitComputerVerification** | Inspect | 1 | The case checks that the instrument unit has one guidance computer (LVDC). The expected count comes from the requirement. |
| <a id="IuCommandAuthorityVerification"></a>**IuCommandAuthorityVerification** | Analyze | 1 | The case checks the state order and the state entry clock values of the launch sequencer of the instrument unit. On entry, each state sends the command of an event. The expected values come from the event times of the launch (SBS, CH and the Execution package). The sequencer sends the S-IC ignition command in place of the ground launch sequence. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. |
| <a id="LesJettisonVerification"></a>**LesJettisonVerification** | Analyze | 1 | The case checks the state order of the launch escape system and the clock value of the jettison. The jettison is at the tower jettison of the flight, 197.9 s after liftoff (Execution package, CH event table). The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. |
| <a id="DockingTranspositionVerification"></a>**DockingTranspositionVerification** | Analyze | 1 | The case checks the state order and the state entry clock values of the transposition, the docking and the extraction of the Command and Service Module. The expected values come from the event table of the flight (Execution package, CH). The docking uses the probe and drogue mechanism. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. |
| <a id="CsmPowerSourceVerification"></a>**CsmPowerSourceVerification** | Analyze | 1 | The case checks the electrical power states of the Command and Service Module. The fuel cells of the Service Module give the power until the separation of the two modules. After the separation, the entry batteries give the power. The expected clock value is the time of the CM and SM separation of the flight (Execution package, 701352.7 s after liftoff). The launch sequencer does not send the separation command: the run needs a stimulus for this command. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. |
| <a id="GuidanceTelemetryLatencyVerification"></a>**GuidanceTelemetryLatencyVerification** | Analyze | 1 | The case checks that the telemetry latency of the guidance interface is less than 10 ms. The limit comes from the requirement. The model value of 5 ms is postulated. |
| <a id="CsmPowerTransferVerification"></a>**CsmPowerTransferVerification** | Analyze | 1 | The case checks that the voltage drop of the CSM interface is less than 2 percent. The limit comes from the requirement. The model value of 0.5 percent is postulated. |
| <a id="DpsThrottleRangeVerification"></a>**DpsThrottleRangeVerification** | Analyze | 1 | The case checks the state order of the descent engine, the ignition clock value, the thrust range and the time of the throttle advance. The ignition is at the start of the powered descent, 369185.2 s after liftoff (Execution package). The throttle advance from 10 percent to maximum thrust takes 26 s (CH). The maximum thrust is 43.9 kN (CH). The requirement allows a minimum thrust of 10 percent of the maximum thrust, which is 4.39 kN. The model value is 4.39 kN, which is exactly 10 percent. The source (CH) gives 4.7 kN (10.7 percent). The model rounds this value to the limit of the requirement, so the verdict with the model values is Pass. The limits of the requirement are examples. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The clock is the Ground Elapsed Time plus 8.9 s. |
| <a id="LmAscentDeltaVVerification"></a>**LmAscentDeltaVVerification** | Analyze | 1 | The case checks the delta-v of the LM ascent burn with the delta-v budget analysis. The expected value comes from an independent calculation with the rocket equation: specific impulse 311 s, mass from 4590 kg to 2220 kg, delta-v 2215.3 m/s. This value is 365.3 m/s more than the limit of 1850 m/s of the requirement. The ascent burn has no payload. |
| <a id="FlightSoftwareMemoryFitVerification"></a>**FlightSoftwareMemoryFitVerification** | Analyze | 1 | The case checks that the flight software of each guidance computer fits in the fixed memory of that computer. The expected values come from the octal listings of the programs (Virtual AGC): Comanche 055 uses 36598 words and Luminary 099 uses 36640 words. The computer has 36864 words of fixed memory (36K words, K = 1024). The subject is the spacecraft. The observed values are the values of the model for the computer of the Command Module and the computer of the Lunar Module. |
| <a id="ExecutiveOverloadAlarmVerification"></a>**ExecutiveOverloadAlarmVerification** | Analyze | 1 | The case checks the state order of the response of the flight software to an executive overflow alarm and the alarm code. The expected order is the response to the alarm 1202 (no core set): Normal, Alarm1202, Recovered. The alarm 1202 occurred during the powered descent of Apollo 11. The observed values must come from a run of the state machine. In the usage, the observed values are the planned values of the model, and the planned values are not a run result. The state machine has no event times. The case does not model time. |
| <a id="SicLiftoffThrustVerification"></a>**SicLiftoffThrustVerification** | Analyze | 1 | The case checks that the sea-level thrust of the S-IC is at least 33.0 MN. The expected value of the model is 33.85 MN: five F-1 engines of 6770 kN each (NASA data). |
| <a id="MissionSystemReliabilityVerification"></a>**MissionSystemReliabilityVerification** | Analyze | 1 | The case checks the reliability of the Apollo 11 mission with the lifecycle reliability analysis. The expected values come from an independent calculation with the exponential model: CM 0.9997071 (1.5E-6 per hour for 195.3 h), SM 0.9996095 (2.0E-6 per hour for 195.3 h), LM 0.9998464 (5.5E-6 per hour for 27.93 h). The mission reliability is the product, 0.9991632. This value is more than the limit of 0.999 of the requirement. The failure rates are postulated. The result is not history. |
