# Apollo 11 Mission: Technical Architecture


## 1. Introduction

This document describes the Apollo 11 Mission System technical architecture: the physical hardware components, their interfaces, and the specific flight hardware instances flown on Apollo 11.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. System Overview

The Apollo 11 Mission System is a system-of-systems composed of the Saturn V launch vehicle, the Apollo Spacecraft (Command/Service Module and Lunar Module), and Extravehicular Mobility Units.

<!-- This SVG is automatically rendered from the SysML v2 AST during the Docs-as-Code pipeline execution -->
![Apollo 11 Mission System Interconnection](../diagrams/Apollo11MissionSystemView.svg)


## 3. Technical Components

| ID | Name | Description | Applicable Requirements |
|----|------|-------------|------------------------|
|  | <a id="SaturnVInstrumentUnit"></a>**SaturnVInstrumentUnit** | The 'brain' of the Saturn V, providing guidance and control during ascent. | [CLR-R008](./08_apollo11_technical_requirements.md#IUGuidanceComputer), [CLR-R008](./08_apollo11_technical_requirements.md#IUGuidanceComputer), [CLR-R009](./08_apollo11_technical_requirements.md#IUCommandAuthority), [CLR-R029](./08_apollo11_technical_requirements.md#IUTelemetrySystem), [CLR-R052](./08_apollo11_technical_requirements.md#GNCGuidancePrecision), [CLR-R046](./08_apollo11_technical_requirements.md#LVPayloadInterfaceStructural), [CLR-R071](./08_apollo11_technical_requirements.md#FlightSoftwareDefectRate), [CLR-R080](./08_apollo11_technical_requirements.md#GroundArchivalProtocol), [CLR-R082](./08_apollo11_technical_requirements.md#LaunchAbortThresholds), [CLR-R083](./08_apollo11_technical_requirements.md#SeparationTimerPrecision), [CLR-R085](./08_apollo11_technical_requirements.md#TimingSynchError), [CLR-R090](./08_apollo11_technical_requirements.md#TelemetrySamplingRate), [CLR-R094](./08_apollo11_technical_requirements.md#SextantAngularAccuracy), [CLR-R095](./08_apollo11_technical_requirements.md#StateVectorIntegrationLatency), [CLR-R096](./08_apollo11_technical_requirements.md#CommandTurnaroundLatency), [CLR-R097](./08_apollo11_technical_requirements.md#GroundStationSensitivity), [CLR-R098](./08_apollo11_technical_requirements.md#RelayNetworkBitErrorRate), [CLR-R114](./08_apollo11_technical_requirements.md#SurfaceTimelineSync) |
|  | <a id="ApolloLaunchEscapeSystem"></a>**ApolloLaunchEscapeSystem** | A solid-fueled rocket tower mounted atop the Command Module to pull it away from the launch vehicle in an emergency. | [CLR-R010](./08_apollo11_technical_requirements.md#LESPropulsionType), [CLR-R011](./08_apollo11_technical_requirements.md#LESJettisonCapability) |
|  | <a id="ApolloCommandModule"></a>**ApolloCommandModule** | The conical crew cabin, control center, and reentry vehicle. | [CLR-R012](./08_apollo11_technical_requirements.md#CMHabitableVolume), [CLR-R013](./08_apollo11_technical_requirements.md#CMHeatShield), [CLR-R014](./08_apollo11_technical_requirements.md#CMParachuteSystem), [CLR-R030](./08_apollo11_technical_requirements.md#CMDockingMechanism), [CLR-R051](./08_apollo11_technical_requirements.md#CabinEnvironmentalControlRequirement), [CLR-R060](./08_apollo11_technical_requirements.md#CMHeatShieldThermalPerf), [CLR-R075](./08_apollo11_technical_requirements.md#ImageResolutionStandard), [CLR-R076](./08_apollo11_technical_requirements.md#WasteStorageVolume), [CLR-R079](./08_apollo11_technical_requirements.md#MedicalKitSpecification), [CLR-R081](./08_apollo11_technical_requirements.md#CrewSeatLoadFactor), [CLR-R084](./08_apollo11_technical_requirements.md#CabinPressureHold), [CLR-R089](./08_apollo11_technical_requirements.md#CockpitDisplayRefresh), [CLR-R099](./08_apollo11_technical_requirements.md#TimelineDriftAlert), [CLR-R100](./08_apollo11_technical_requirements.md#SleepAcousticLimit), [CLR-R117](./08_apollo11_technical_requirements.md#ReentryFlightPathAngle) |
|  | <a id="ApolloServiceModule"></a>**ApolloServiceModule** | The primary support module for the Command Module, containing the main engine, power systems, and consumables. | [CLR-R053](./08_apollo11_technical_requirements.md#RCSControlStability), [CLR-R015](./08_apollo11_technical_requirements.md#SMMainPropulsion), [CLR-R016](./08_apollo11_technical_requirements.md#SMAttitudeControl), [CLR-R017](./08_apollo11_technical_requirements.md#SMPowerGeneration), [CLR-R031](./08_apollo11_technical_requirements.md#SMThermalControlSystem), [CLR-R056](./08_apollo11_technical_requirements.md#SPSIgnitionReliability), [CLR-R073](./08_apollo11_technical_requirements.md#MaterialVacuumResistance), [CLR-R078](./08_apollo11_technical_requirements.md#SystemRedundancyMapping), [CLR-R093](./08_apollo11_technical_requirements.md#TranspositionManeuverRate), [CLR-R101](./08_apollo11_technical_requirements.md#TargetOrbitPerigee) |
|  | <a id="ApolloCommandServiceModule"></a>**ApolloCommandServiceModule** | The combined Command and Service Module (CSM), which functions as the primary spacecraft for lunar transit and Earth return. |  |
|  | <a id="ApolloLunarModule"></a>**ApolloLunarModule** | The two-stage vehicle that performed the lunar landing and ascent. |  |
|  | <a id="LunarModuleDescentStage"></a>**LunarModuleDescentStage** | The lower portion of the Lunar Module, used for the powered landing and as a launch platform for the ascent stage. | [CLR-R054](./08_apollo11_technical_requirements.md#LMDSRadarPrecision), [CLR-R018](./08_apollo11_technical_requirements.md#LMDSThrottleableEngine), [CLR-R019](./08_apollo11_technical_requirements.md#LMDSLandingGear), [CLR-R032](./08_apollo11_technical_requirements.md#LMDSLaunchPlatform), [CLR-R050](./08_apollo11_technical_requirements.md#LMDSVelocityLimits), [CLR-R050](./08_apollo11_technical_requirements.md#LMDSVelocityLimits), [CLR-R057](./08_apollo11_technical_requirements.md#DPSThrottlingRange), [CLR-R069](./08_apollo11_technical_requirements.md#EASEPOperationalDuration), [CLR-R107](./08_apollo11_technical_requirements.md#LandingRadarLockTime), [CLR-R108](./08_apollo11_technical_requirements.md#PostLandingSafeTime), [CLR-R112](./08_apollo11_technical_requirements.md#EasepThermalInsulation) |
|  | <a id="LunarModuleAscentStage"></a>**LunarModuleAscentStage** | The upper portion of the Lunar Module, which served as the crew cabin and ascent vehicle to leave the lunar surface. | [CLR-R020](./08_apollo11_technical_requirements.md#LMASAscentEngine), [CLR-R021](./08_apollo11_technical_requirements.md#LMASCrewCabin), [CLR-R033](./08_apollo11_technical_requirements.md#LMASRendezvousRadar), [CLR-R058](./08_apollo11_technical_requirements.md#LMASBurnDuration), [CLR-R067](./08_apollo11_technical_requirements.md#CommVideoBandwidth), [CLR-R102](./08_apollo11_technical_requirements.md#HatchClearanceDimensions), [CLR-R103](./08_apollo11_technical_requirements.md#LmComputerAlignmentTime), [CLR-R106](./08_apollo11_technical_requirements.md#DskyDisplayBrightness), [CLR-R109](./08_apollo11_technical_requirements.md#LmCabinIntegrityLeakRate), [CLR-R115](./08_apollo11_technical_requirements.md#LmAscentDeltaVMinimum), [CLR-R116](./08_apollo11_technical_requirements.md#RendezvousOrbitTarget) |
|  | <a id="ApolloSpacecraftLMAdapter"></a>**ApolloSpacecraftLMAdapter** | A conical structure that housed the Lunar Module during launch and connected the Apollo spacecraft to the Saturn V. | [CLR-R046](./08_apollo11_technical_requirements.md#LVPayloadInterfaceStructural), [CLR-R047](./08_apollo11_technical_requirements.md#SLALMDeployment), [CLR-R092](./08_apollo11_technical_requirements.md#SlaSeparationVelocity) |
|  | <a id="F1"></a>**F-1** | A single-chamber liquid-propellant rocket engine, the most powerful ever built, used in the S-IC first stage. |  |
|  | <a id="J2"></a>**J-2** | A liquid-fuel cryogenic rocket engine used in the S-II and S-IVB stages, notable for its restart capability. |  |
|  | <a id="SIVB"></a>**S-IVB** | The third stage of the Saturn V, responsible for the final push into Earth orbit and the critical Translunar Injection burn. | [CLR-R006](./08_apollo11_technical_requirements.md#SIVBEngineConfiguration), [CLR-R007](./08_apollo11_technical_requirements.md#SIVBRestartCapability), [CLR-R028](./08_apollo11_technical_requirements.md#SIVBAttitudeControlSystem), [CLR-R088](./08_apollo11_technical_requirements.md#CutoffDeltaVError), [CLR-R091](./08_apollo11_technical_requirements.md#PostTliSeparationVelocity) |
|  | <a id="SII"></a>**S-II** | The second stage of the Saturn V, providing massive thrust in the upper atmosphere and vacuum of space. | [CLR-R004](./08_apollo11_technical_requirements.md#SIIEngineConfiguration), [CLR-R005](./08_apollo11_technical_requirements.md#SIIPropellantType), [CLR-R027](./08_apollo11_technical_requirements.md#SIIStructuralIntegrity), [CLR-R087](./08_apollo11_technical_requirements.md#StagingShockLimit) |
|  | <a id="SIC"></a>**S-IC** | The first stage of the Saturn V, providing the initial ~7.7 million pounds of thrust for liftoff. | [CLR-R001](./08_apollo11_technical_requirements.md#SICEngineConfiguration), [CLR-R002](./08_apollo11_technical_requirements.md#SICPropellantCompatibility), [CLR-R003](./08_apollo11_technical_requirements.md#SICGimbalCapability), [CLR-R026](./08_apollo11_technical_requirements.md#SICSeparationSystem), [CLR-R086](./08_apollo11_technical_requirements.md#EngineStartLatency) |
|  | <a id="PressureSuiteAssembly"></a>**PressureSuiteAssembly** | The main suit portion, providing pressure and mobility. | [CLR-R022](./08_apollo11_technical_requirements.md#PSAPressureContainment), [CLR-R023](./08_apollo11_technical_requirements.md#PSAMobility), [CLR-R034](./08_apollo11_technical_requirements.md#PSAHelmetVisibility), [CLR-R068](./08_apollo11_technical_requirements.md#EMUPressureContainment), [CLR-R110](./08_apollo11_technical_requirements.md#SymbolicMountRigidity), [CLR-R111](./08_apollo11_technical_requirements.md#SampleToolMechanicalAdvantage), [CLR-R113](./08_apollo11_technical_requirements.md#EvaCommunicationRange) |
|  | <a id="PortableLifeSupportSystem"></a>**PortableLifeSupportSystem** | The 'backpack' containing oxygen, CO2 scrubbers, cooling water, and communications equipment. | [CLR-R024](./08_apollo11_technical_requirements.md#PLSSOxygenSupply), [CLR-R024](./08_apollo11_technical_requirements.md#PLSSOxygenSupply), [CLR-R025](./08_apollo11_technical_requirements.md#PLSSContaminantRemoval), [CLR-R025](./08_apollo11_technical_requirements.md#PLSSContaminantRemoval), [CLR-R035](./08_apollo11_technical_requirements.md#PLSSCoolingSystem), [CLR-R035](./08_apollo11_technical_requirements.md#PLSSCoolingSystem) |


## 4. System of Systems Composition

The Apollo 11 Mission System is composed of the following constituent systems:

<a id="Apollo11MissionSystem"></a>**Apollo11MissionSystem** —  A system-of-systems comprising the Saturn V launch vehicle, Apollo spacecraft (CSM and LM), and Extravehicular Mobility Units.

**Constituent systems:**

* **Saturn V (SA-506):** Launch vehicle providing ascent from Earth to Trans-Lunar Injection.
* **Apollo Spacecraft (CSM-107 Columbia / LM-5 Eagle):** Crew cabin and lunar lander for the lunar transit, landing, and Earth return.
* **Extravehicular Mobility Units:** Personal life-support systems enabling lunar surface operations.



## 5. Flight Hardware Instances (Apollo 11)

The following individual hardware items were assigned to the Apollo 11 mission:

| Designation | Type | Call Sign |
|-------------|------|-----------|
| **SA-506** | Saturn V Launch Vehicle | — |
| **CSM-107** | Command/Service Module | Columbia |
| **LM-5** | Lunar Module | Eagle |


## 6. System Interfaces

The following interfaces define the connections between major subsystems:

* <a id="PayloadInterfacePort"></a>**PayloadInterfacePort** (PortDefinition): Defines the connection point on the launch vehicle that structurally supports and electrically interfaces with the spacecraft payload before separation.
* <a id="StagingPort"></a>**StagingPort** (PortDefinition): A single definition for a staging interface port, viewed from the 'source' (lower) stage.
* <a id="ControlPort"></a>**ControlPort** (PortDefinition): A single definition for a guidance interface port, viewed from the 'controller' (e.g., Instrument Unit).
* <a id="UmbilicalPort"></a>**UmbilicalPort** (PortDefinition): A single definition for an umbilical port, viewed from the 'supplier' (e.g., Service Module).
* <a id="DockingPort"></a>**DockingPort** (PortDefinition): A symmetric port for docking, where flows can be bidirectional.
* <a id="LMStagingPort"></a>**LMStagingPort** (PortDefinition): A single definition for the Lunar Module staging port, viewed from the 'platform' (Descent Stage).
* <a id="EVAUmbilicalPort"></a>**EVAUmbilicalPort** (PortDefinition): A single definition for the spacesuit umbilical, viewed from the 'supplier' (the PLSS backpack).
* <a id="LaunchEscapeSystemPort"></a>**LaunchEscapeSystemPort** (PortDefinition): Defines the connection point on the Command Module that supports and controls the LES.
* <a id="StagingInterface"></a>**StagingInterface** (InterfaceDefinition): Defines the contract for a connection between two rocket stages.
* <a id="GuidanceInterface"></a>**GuidanceInterface** (InterfaceDefinition): Defines the contract for a connection between a controller (IU) and a controlled component (S-IVB).
* <a id="CSMInterface"></a>**CSMInterface** (InterfaceDefinition): Defines the contract for the umbilical connection between the Command and Service Modules.
* <a id="DockingInterface"></a>**DockingInterface** (InterfaceDefinition): Defines the contract for a symmetric docking connection between two vehicles.
* <a id="LMStagingInterface"></a>**LMStagingInterface** (InterfaceDefinition): Defines the contract for the connection between the two stages of the Lunar Module.
* <a id="EVAInterface"></a>**EVAInterface** (InterfaceDefinition): Defines the contract for the connection between the spacesuit and its life support backpack.
* <a id="LVPayloadInterface"></a>**LVPayloadInterface** (InterfaceDefinition): Defines the contract for the primary connection between the launch vehicle (Instrument Unit) and the spacecraft payload (SLA).
* <a id="LESInterface"></a>**LESInterface** (InterfaceDefinition): Defines the contract for the connection between the Command Module and the Launch Escape System.
