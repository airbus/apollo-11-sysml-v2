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
|  | <a id="SolidRocketMotorSet"></a>**SolidRocketMotorSet** | A set of identical solid-propellant rocket motors on one stage. The set has no mass value, because the mass of the motors is inside the dry mass of the stage. |  |
|  | <a id="Interstage"></a>**Interstage** | A conical or cylindrical structure between two stages. It carries the loads between the stages. It stays with the upper stage or the lower stage when the stages separate. No source in the repo gives its mass. The model sets no mass value, because the mass may be inside a stage dry mass. |  |
|  | <a id="AuxiliaryPropulsionModule"></a>**AuxiliaryPropulsionModule** | One module of the S-IVB Auxiliary Propulsion System. It has hypergolic attitude control engines and one ullage engine. The S-IVB has two modules, 180 degrees apart, on the aft end of the stage. Source: A10 lines 3383-3389. | [CLR-R028](./08_apollo11_technical_requirements.md#SIVBAttitudeControlSystem), [CLR-R028](./08_apollo11_technical_requirements.md#SIVBAttitudeControlSystem), [CLR-R091](./08_apollo11_technical_requirements.md#PostTliSeparationVelocity), [CLR-R091](./08_apollo11_technical_requirements.md#PostTliSeparationVelocity) |
|  | <a id="EmergencyDetectionSystem"></a>**EmergencyDetectionSystem** | The part of the Emergency Detection System that is in the instrument unit. It senses conditions that can cause a launch vehicle failure during the boost phase. It has triple redundant sensors and majority voting logic for automatic aborts. Source: A10 lines 718-735 and line 3642. |  |
|  | <a id="LaunchEscapeMotor"></a>**LaunchEscapeMotor** | A solid-propellant motor of the Launch Escape System. The system has three such motors: the launch escape motor, the pitch control motor and the tower jettison motor. Source: A10 lines 3980-3982. No source in the repo gives thrust or mass of the single motors. |  |
|  | <a id="SaturnVInstrumentUnit"></a>**SaturnVInstrumentUnit** | The 'brain' of the Saturn V, providing guidance and control during ascent. |  |
|  | <a id="ApolloLaunchEscapeSystem"></a>**ApolloLaunchEscapeSystem** | A solid-fueled rocket tower mounted atop the Command Module to pull it away from the launch vehicle in an emergency. The system stays a HardwareComponent with one mass value of 4170 kg. No source gives dry mass and propellant mass of the motors, so the system is not a FuelledComponent. | [CLR-R010](./08_apollo11_technical_requirements.md#LESPropulsionType), [CLR-R011](./08_apollo11_technical_requirements.md#LESJettisonCapability), [CLR-R061](./08_apollo11_technical_requirements.md#PyrotechnicInitiationReliability) |
|  | <a id="ReactionControlQuad"></a>**ReactionControlQuad** | A cluster of small attitude control engines. The Service Module has four clusters of four chambers each. The Lunar Module has four quads of four engines each. The quad has no mass value and no thrust value in the definition: no source in the repo gives the Service Module thrust, and the mass is inside the module mass. | [CLR-R016](./08_apollo11_technical_requirements.md#SMAttitudeControl), [CLR-R093](./08_apollo11_technical_requirements.md#TranspositionManeuverRate) |
|  | <a id="HeatShield"></a>**HeatShield** | One segment of the ablative heat shield of the Command Module. It protects the crew and the structure from the heat of atmospheric reentry. The segment has no mass value, because its mass is inside the Command Module mass. | [CLR-R013](./08_apollo11_technical_requirements.md#CMHeatShield), [CLR-R013](./08_apollo11_technical_requirements.md#CMHeatShield), [CLR-R013](./08_apollo11_technical_requirements.md#CMHeatShield), [CLR-R060](./08_apollo11_technical_requirements.md#CMHeatShieldThermalPerf), [CLR-R060](./08_apollo11_technical_requirements.md#CMHeatShieldThermalPerf), [CLR-R060](./08_apollo11_technical_requirements.md#CMHeatShieldThermalPerf) |
|  | <a id="ParachuteSet"></a>**ParachuteSet** | The parachute system of the Command Module. It slows the module for a water landing. The set has no mass value, because its mass is inside the Command Module mass. | [CLR-R014](./08_apollo11_technical_requirements.md#CMParachuteSystem), [CLR-R061](./08_apollo11_technical_requirements.md#PyrotechnicInitiationReliability) |
|  | <a id="DockingProbe"></a>**DockingProbe** | The probe of the Command Module docking mechanism. It fits into the drogue of the Lunar Module. | [CLR-R030](./08_apollo11_technical_requirements.md#CMDockingMechanism) |
|  | <a id="DockingDrogue"></a>**DockingDrogue** | The dish-shaped drogue of the Lunar Module docking mechanism, at the top of the ascent stage. It receives the probe of the Command Module. Source: CH lines 7036-7044. |  |
|  | <a id="LandingGearAssembly"></a>**LandingGearAssembly** | One retractable landing gear leg of the Lunar Module descent stage. It absorbs the energy of the lunar touchdown. The leg has no mass value, because its mass is inside the descent stage dry mass. | [CLR-R019](./08_apollo11_technical_requirements.md#LMDSLandingGear), [CLR-R063](./08_apollo11_technical_requirements.md#LMDSLandingGearEnergy) |
|  | <a id="Radiator"></a>**Radiator** | A set of radiators on the outside of the Service Module. They reject waste heat to space. The set has no mass value, because its mass is inside the Service Module mass. | [CLR-R031](./08_apollo11_technical_requirements.md#SMThermalControlSystem), [CLR-R031](./08_apollo11_technical_requirements.md#SMThermalControlSystem) |
|  | <a id="ApolloCommandModule"></a>**ApolloCommandModule** | The conical crew cabin, control center, and reentry vehicle. | [CLR-R012](./08_apollo11_technical_requirements.md#CMHabitableVolume), [CLR-R052](./08_apollo11_technical_requirements.md#GNCGuidancePrecision), [CLR-R051](./08_apollo11_technical_requirements.md#CabinEnvironmentalControlRequirement), [CLR-R064](./08_apollo11_technical_requirements.md#ECSWaterSupplyRate), [CLR-R065](./08_apollo11_technical_requirements.md#ECSFilterEfficiency), [CLR-R075](./08_apollo11_technical_requirements.md#ImageResolutionStandard), [CLR-R076](./08_apollo11_technical_requirements.md#WasteStorageVolume), [CLR-R079](./08_apollo11_technical_requirements.md#MedicalKitSpecification), [CLR-R081](./08_apollo11_technical_requirements.md#CrewSeatLoadFactor), [CLR-R084](./08_apollo11_technical_requirements.md#CabinPressureHold), [CLR-R089](./08_apollo11_technical_requirements.md#CockpitDisplayRefresh), [CLR-R099](./08_apollo11_technical_requirements.md#TimelineDriftAlert), [CLR-R100](./08_apollo11_technical_requirements.md#SleepAcousticLimit), [CLR-R117](./08_apollo11_technical_requirements.md#ReentryFlightPathAngle) |
|  | <a id="ApolloServiceModule"></a>**ApolloServiceModule** | The primary support module for the Command Module, containing the main engine, power systems, and consumables. | [CLR-R053](./08_apollo11_technical_requirements.md#RCSControlStability), [CLR-R073](./08_apollo11_technical_requirements.md#MaterialVacuumResistance), [CLR-R101](./08_apollo11_technical_requirements.md#TargetOrbitPerigee) |
|  | <a id="sps"></a>**sps** | The gimballed Service Propulsion System engine. It can restart up to 30 times (A10 lines 3997-3998). The engine mass is inside the dry mass. The module values maxThrust and specificImpulse stay as they are. |  |
|  | <a id="ApolloCommandServiceModule"></a>**ApolloCommandServiceModule** | The combined Command and Service Module (CSM), which functions as the primary spacecraft for lunar transit and Earth return. The failure rate is the sum of the failure rates of the two modules (series model). |  |
|  | <a id="ApolloLunarModule"></a>**ApolloLunarModule** | The two-stage vehicle that performed the lunar landing and ascent. The failure rate is the sum of the two stage failure rates (series model). |  |
|  | <a id="LunarModuleDescentStage"></a>**LunarModuleDescentStage** | The lower portion of the Lunar Module, used for the powered landing and as a launch platform for the ascent stage. The lunar surface equipment is stowed in the descent stage. Source for the EASEP stowage: CH lines 18895-18897 (scientific equipment bay, left rear quadrant). No source in the repository names the bay of the other items. The items have no mass value. | [CLR-R032](./08_apollo11_technical_requirements.md#LMDSLaunchPlatform), [CLR-R050](./08_apollo11_technical_requirements.md#LMDSVelocityLimits), [CLR-R108](./08_apollo11_technical_requirements.md#PostLandingSafeTime) |
|  | <a id="dps"></a>**dps** | The throttleable descent engine. The engine mass is inside the dry mass. The module values maxThrust and specificImpulse stay as they are. |  |
|  | <a id="LunarModuleAscentStage"></a>**LunarModuleAscentStage** | The upper portion of the Lunar Module, which served as the crew cabin and ascent vehicle to leave the lunar surface. The ascent stage has VHF, S-band and rendezvous radar capabilities. Source: A10 lines 4005-4007. | [CLR-R021](./08_apollo11_technical_requirements.md#LMASCrewCabin), [CLR-R067](./08_apollo11_technical_requirements.md#CommVideoBandwidth), [CLR-R102](./08_apollo11_technical_requirements.md#HatchClearanceDimensions), [CLR-R109](./08_apollo11_technical_requirements.md#LmCabinIntegrityLeakRate), [CLR-R115](./08_apollo11_technical_requirements.md#LmAscentDeltaVMinimum) |
|  | <a id="aps"></a>**aps** | The fixed-thrust ascent engine. The engine mass is inside the dry mass. The module values maxThrust and specificImpulse stay as they are. |  |
|  | <a id="ApolloSpacecraftLMAdapter"></a>**ApolloSpacecraftLMAdapter** | A conical structure that housed the Lunar Module during launch and connected the Apollo spacecraft to the Saturn V. | [CLR-R047](./08_apollo11_technical_requirements.md#SLAPanelJettisonLMRelease), [CLR-R061](./08_apollo11_technical_requirements.md#PyrotechnicInitiationReliability), [CLR-R092](./08_apollo11_technical_requirements.md#SlaSeparationVelocity) |
|  | <a id="F1"></a>**F-1** | A single-chamber liquid-propellant rocket engine. It is the most powerful single-chamber liquid-fuel engine ever built. It powered the S-IC first stage. |  |
|  | <a id="J2"></a>**J-2** | A liquid-fuel cryogenic rocket engine used in the S-II and S-IVB stages. The S-IVB engine could restart in orbit. The S-II engines had no restart role. | [CLR-R007](./08_apollo11_technical_requirements.md#SIVBRestartCapability) |
|  | <a id="SIVB"></a>**S-IVB** | The third stage of the Saturn V, responsible for the final push into Earth orbit and the critical Translunar Injection burn. Source: NASA SP-4029, ground ignition weights of SA-506 (secondary, from MPR-SAT-FE-69-9). The dry mass is the stage structure (24,852 lbm) plus pressurants and APS fluids (1,656 lbm). It excludes the interstage and the instrument unit. The propellant mass is the loaded LOX and LH2 (236,105 lbm) and includes residuals. The attributes massAtIgnition and massAtCutoff have no value. The weight table in A10 (lines 1618-1626) lost the alignment of its numbers in the text copy, so the S-IVB values are not safe. |  |
|  | <a id="SII"></a>**S-II** | The second stage of the Saturn V, providing massive thrust in the upper atmosphere and vacuum of space. |  |
|  | <a id="SIC"></a>**S-IC** | The first stage of the Saturn V, providing about 7.6 million pounds of thrust for liftoff. |  |
|  | <a id="PressureGarmentAssembly"></a>**PressureGarmentAssembly** | The main suit portion, providing pressure and mobility. | [CLR-R022](./08_apollo11_technical_requirements.md#PSAPressureContainment), [CLR-R023](./08_apollo11_technical_requirements.md#PSAMobility), [CLR-R034](./08_apollo11_technical_requirements.md#PSAHelmetVisibility), [CLR-R068](./08_apollo11_technical_requirements.md#EMUPressureContainment) |
|  | <a id="PortableLifeSupportSystem"></a>**PortableLifeSupportSystem** | The 'backpack' containing oxygen, CO2 scrubbers, cooling water, and communications equipment. | [CLR-R024](./08_apollo11_technical_requirements.md#PLSSOxygenSupply), [CLR-R025](./08_apollo11_technical_requirements.md#PLSSContaminantRemoval), [CLR-R035](./08_apollo11_technical_requirements.md#PLSSCoolingSystem), [CLR-R113](./08_apollo11_technical_requirements.md#EvaCommunicationRange) |
|  | <a id="LiquidCoolingGarment"></a>**LiquidCoolingGarment** | The liquid-cooled undergarment of the EMU. It is a part of the EMU list in CH lines 14486-14489. |  |
|  | <a id="VisorAssembly"></a>**VisorAssembly** | The visor assembly of the EMU. It is a part of the EMU list in CH lines 14486-14489. |  |
|  | <a id="EMUGloves"></a>**EMUGloves** | The gloves of the EMU. They are a part of the EMU list in CH lines 14486-14489. |  |
|  | <a id="EMUBoots"></a>**EMUBoots** | The boots of the EMU. They are a part of the EMU list in CH lines 14486-14489. |  |
|  | <a id="OxygenPurgeSystem"></a>**OxygenPurgeSystem** | The oxygen purge system of the EMU. It is a part of the EMU list in CH lines 14486-14489. |  |
|  | <a id="LunarSurfaceEquipment"></a>**LunarSurfaceEquipment** | An item that the crew carries to the lunar surface in the Lunar Module and uses or leaves there. |  |
|  | <a id="DSKY"></a>**DSKY** | The display and keyboard unit that gives the crew an interface to the guidance computer. The Command Module has two units: one on the main control panel and one in the lower equipment bay, next to the sextant. The Lunar Module has one unit. Source: SBS lines 4260-4264. | [CLR-R106](./08_apollo11_technical_requirements.md#DskyDisplayBrightness) |
|  | <a id="OpticalSextant"></a>**OpticalSextant** | The sextant (the Alignment Optical Telescope) in the lower equipment bay of the Command Module. The crew uses it for star sightings, to align the inertial measurement unit. It is for navigation only. Source: SBS lines 3048-3054. | [CLR-R094](./08_apollo11_technical_requirements.md#SextantAngularAccuracy) |
|  | <a id="UnifiedSBandSystem"></a>**UnifiedSBandSystem** | The unified S-band radio system. It ties the signals for tracking, telemetry, voice, television and command into one radio carrier. Source: CH lines 6333-6336. The instrument unit and the spacecraft each carry one (A10 lines 1546-1547 and A12 lines 12484-12491). |  |
|  | <a id="VHFTransceiver"></a>**VHFTransceiver** | The very high frequency (VHF) radio for voice communication. The Lunar Module has VHF capability (A10 lines 4005-4007). The recovery forces had VHF voice contact with the Command Module (CH line 17243). | [CLR-R077](./08_apollo11_technical_requirements.md#VHFLinkFrequencyBand), [CLR-R077](./08_apollo11_technical_requirements.md#VHFLinkFrequencyBand) |
|  | <a id="HighGainAntenna"></a>**HighGainAntenna** | A directional S-band antenna that points at the Earth. The model uses this name for the steerable S-band antenna of the Lunar Module. Source: CH line 7753. |  |
|  | <a id="LandingRadar"></a>**LandingRadar** | The landing radar of the Lunar Module descent stage. It is tied into the guidance and navigation system. The antenna is on the underside of the descent stage. Source: CH lines 7398 and 8066-8072. The crew switched it on and checked it in lunar orbit, before the descent (CH lines 16511-16512). | [CLR-R054](./08_apollo11_technical_requirements.md#LMDSRadarPrecision), [CLR-R107](./08_apollo11_technical_requirements.md#LandingRadarLockTime) |
|  | <a id="RendezvousRadar"></a>**RendezvousRadar** | The rendezvous radar of the Lunar Module ascent stage. Source: A10 lines 4005-4007, CH lines 8066-8070. | [CLR-R033](./08_apollo11_technical_requirements.md#LMASRendezvousRadar), [CLR-R116](./08_apollo11_technical_requirements.md#RendezvousOrbitTarget) |
|  | <a id="LVDC"></a>**LVDC** | The Launch Vehicle Digital Computer, in the instrument unit. It controls the Saturn V during the whole flight, from just before liftoff. The model does not describe the flight program. Source: SBS lines 164-166 and A10 lines 1224-1230. |  |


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

* <a id="spacecraftControlPort"></a>**spacecraftControlPort** (PortUsage): A shortcut for the crew. The crew flies the transposition and the docking. The model has no crew behavior, so the sequencer sends the commands to the Command and Service Module.
* <a id="towerJettisonPort"></a>**towerJettisonPort** (PortUsage): A shortcut for the crew. The crew starts the tower jettison. The model has no crew behavior, so the sequencer sends the command to the launch escape system.
* <a id="lowerPort"></a>**lowerPort** (PortUsage): Structural attachment to the forward end of the S-IVB stage. Source: A10 line 3612.
* <a id="upperStagePort"></a>**upperStagePort** (PortUsage): Structural attachment of the instrument unit. Source: A10 line 3612.
* <a id="controlPort"></a>**controlPort** (PortUsage): The IU commands the cutoff and the separation of this stage. The ignition is a ground sequence (A12 line 14433).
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
