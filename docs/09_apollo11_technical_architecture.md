# Apollo 11 Mission: Technical Architecture


## 1. Introduction

This document describes the Apollo 11 Mission System technical architecture: the physical hardware components, the flight software that runs on the hardware, their interfaces, and the specific flight hardware instances flown on Apollo 11.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. System Overview

The Apollo 11 Mission System is a system of systems. It consists of the Saturn V launch vehicle, the Apollo Spacecraft (Command/Service Module and Lunar Module) and Extravehicular Mobility Units.

<!-- This SVG is automatically rendered from the SysML v2 AST during the Docs-as-Code pipeline execution -->
![Apollo 11 Mission System Interconnection](../diagrams/Apollo11MissionSystemView.svg)


## 3. Technical Components

| ID | Name | Description | Applicable Requirements |
|----|------|-------------|------------------------|
|  | <a id="SolidRocketMotorSet"></a>**SolidRocketMotorSet** | A set of identical solid-propellant rocket motors on one stage. The set has no mass value, because the mass of the motors is inside the dry mass of the stage. |  |
|  | <a id="Interstage"></a>**Interstage** | A conical or cylindrical structure between two stages. It carries the loads between the stages. It stays with the upper stage or the lower stage when the stages separate. No source in the repo gives its mass. The model sets no mass value, because the mass may be inside a stage dry mass. |  |
|  | <a id="AuxiliaryPropulsionModule"></a>**AuxiliaryPropulsionModule** | One module of the S-IVB Auxiliary Propulsion System. It has hypergolic attitude control engines and one ullage engine. The S-IVB has two modules, 180 degrees apart, on the aft end of the stage. Source: A10 lines 3383-3389. | [CLR-R028](./08_apollo11_technical_requirements.md#SIVBAttitudeControlSystem), [CLR-R091](./08_apollo11_technical_requirements.md#PostTliSeparationVelocity) |
|  | <a id="EmergencyDetectionSystem"></a>**EmergencyDetectionSystem** | The part of the Emergency Detection System that is in the instrument unit. It senses conditions that can cause a launch vehicle failure during the boost phase. It has triple redundant sensors and majority voting logic for automatic aborts. Source: A10 lines 718-735 and line 3642. |  |
|  | <a id="LaunchEscapeMotor"></a>**LaunchEscapeMotor** | A solid-propellant motor of the Launch Escape System. The system has three such motors: the launch escape motor, the pitch control motor and the tower jettison motor. Source: A10 lines 3980-3982. No source in the repo gives thrust or mass of the single motors. |  |
|  | <a id="SaturnVInstrumentUnit"></a>**SaturnVInstrumentUnit** | The 'brain' of the Saturn V, providing guidance and control during ascent. |  |
|  | <a id="ApolloLaunchEscapeSystem"></a>**ApolloLaunchEscapeSystem** | A solid-fueled rocket tower mounted atop the Command Module to pull it away from the launch vehicle in an emergency. The system stays a HardwareComponent with one mass value of 4170 kg. No source gives dry mass and propellant mass of the motors, so the system is not a FuelledComponent. | [CLR-R010](./08_apollo11_technical_requirements.md#LESPropulsionType), [CLR-R011](./08_apollo11_technical_requirements.md#LESJettisonCapability), [CLR-R061](./08_apollo11_technical_requirements.md#PyrotechnicInitiationReliability) |
|  | <a id="ReactionControlQuad"></a>**ReactionControlQuad** | A cluster of small attitude control engines. The Service Module has four clusters of four chambers each. The Lunar Module has four quads of four engines each. The quad has no mass value and no thrust value in the definition: no source in the repo gives the Service Module thrust, and the mass is inside the module mass. | [CLR-R016](./08_apollo11_technical_requirements.md#SMAttitudeControl), [CLR-R093](./08_apollo11_technical_requirements.md#TranspositionManeuverRate) |
|  | <a id="HeatShield"></a>**HeatShield** | One segment of the ablative heat shield of the Command Module. It protects the crew and the structure from the heat of atmospheric reentry. The segment has no mass value, because its mass is inside the Command Module mass. | [CLR-R013](./08_apollo11_technical_requirements.md#CMHeatShield), [CLR-R060](./08_apollo11_technical_requirements.md#CMHeatShieldThermalPerf) |
|  | <a id="ParachuteSet"></a>**ParachuteSet** | The parachute system of the Command Module. It slows the module for a water landing. The set has no mass value, because its mass is inside the Command Module mass. | [CLR-R014](./08_apollo11_technical_requirements.md#CMParachuteSystem), [CLR-R061](./08_apollo11_technical_requirements.md#PyrotechnicInitiationReliability) |
|  | <a id="DockingProbe"></a>**DockingProbe** | The probe of the Command Module docking mechanism. It fits into the drogue of the Lunar Module. | [CLR-R030](./08_apollo11_technical_requirements.md#CMDockingMechanism) |
|  | <a id="DockingDrogue"></a>**DockingDrogue** | The dish-shaped drogue of the Lunar Module docking mechanism, at the top of the ascent stage. It receives the probe of the Command Module. Source: CH lines 7036-7044. |  |
|  | <a id="LandingGearAssembly"></a>**LandingGearAssembly** | One retractable landing gear leg of the Lunar Module descent stage. It absorbs the energy of the lunar touchdown. The leg has no mass value, because its mass is inside the descent stage dry mass. | [CLR-R019](./08_apollo11_technical_requirements.md#LMDSLandingGear), [CLR-R063](./08_apollo11_technical_requirements.md#LMDSLandingGearEnergy) |
|  | <a id="Radiator"></a>**Radiator** | A set of radiators on the outside of the Service Module. They reject waste heat to space. The set has no mass value, because its mass is inside the Service Module mass. | [CLR-R031](./08_apollo11_technical_requirements.md#SMThermalControlSystem) |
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
|  | <a id="ApolloGuidanceComputer"></a>**ApolloGuidanceComputer** | The Apollo Guidance Computer (AGC). Every lunar landing mission had two: one in the Command Module (the CMC) and one in the Lunar Module (the LGC). The two computers used essentially the same hardware and different software. Source: SBS lines 4075-4087 and 4218-4222. The model sets no mass value. The source gives about 70 pounds, and this mass is part of the module mass. The computer is the hardware. The flight software runs on it (the part flightSoftware). | [CLR-R095](./08_apollo11_technical_requirements.md#StateVectorIntegrationLatency), [CLR-R103](./08_apollo11_technical_requirements.md#LmComputerAlignmentTime), [CLR-R118](./08_apollo11_technical_requirements.md#FlightSoftwareMemoryFit) |
|  | <a id="DSKY"></a>**DSKY** | The display and keyboard unit that gives the crew an interface to the guidance computer. The Command Module has two units: one on the main control panel and one in the lower equipment bay, next to the sextant. The Lunar Module has one unit. Source: SBS lines 4260-4264. | [CLR-R106](./08_apollo11_technical_requirements.md#DskyDisplayBrightness) |
|  | <a id="InertialMeasurementUnit"></a>**InertialMeasurementUnit** | The inertial measurement unit (IMU) is a stable platform with gyroscopes and accelerometers. It finds changes of the attitude and of the motion of the vehicle and sends them to the guidance computer. The Command Module and the Lunar Module each have an identical unit. The instrument unit of the Saturn V has a similar unit, which the model does not include. Source: SBS lines 4371-4397. |  |
|  | <a id="OpticalSextant"></a>**OpticalSextant** | The sextant (the Alignment Optical Telescope) in the lower equipment bay of the Command Module. The crew uses it for star sightings, to align the inertial measurement unit. It is for navigation only. Source: SBS lines 3048-3054. | [CLR-R094](./08_apollo11_technical_requirements.md#SextantAngularAccuracy) |
|  | <a id="UnifiedSBandSystem"></a>**UnifiedSBandSystem** | The unified S-band radio system. It ties the signals for tracking, telemetry, voice, television and command into one radio carrier. Source: CH lines 6333-6336. The instrument unit and the spacecraft each carry one (A10 lines 1546-1547 and A12 lines 12484-12491). |  |
|  | <a id="VHFTransceiver"></a>**VHFTransceiver** | The very high frequency (VHF) radio for voice communication. The Lunar Module has VHF capability (A10 lines 4005-4007). The recovery forces had VHF voice contact with the Command Module (CH line 17243). | [CLR-R077](./08_apollo11_technical_requirements.md#VHFLinkFrequencyBand) |
|  | <a id="HighGainAntenna"></a>**HighGainAntenna** | A directional S-band antenna that points at the Earth. The model uses this name for the steerable S-band antenna of the Lunar Module. Source: CH line 7753. |  |
|  | <a id="LandingRadar"></a>**LandingRadar** | The landing radar of the Lunar Module descent stage. It is tied into the guidance and navigation system. The antenna is on the underside of the descent stage. Source: CH lines 7398 and 8066-8072. The crew switched it on and checked it in lunar orbit, before the descent (CH lines 16511-16512). | [CLR-R054](./08_apollo11_technical_requirements.md#LMDSRadarPrecision), [CLR-R107](./08_apollo11_technical_requirements.md#LandingRadarLockTime) |
|  | <a id="RendezvousRadar"></a>**RendezvousRadar** | The rendezvous radar of the Lunar Module ascent stage. Source: A10 lines 4005-4007, CH lines 8066-8070. | [CLR-R033](./08_apollo11_technical_requirements.md#LMASRendezvousRadar), [CLR-R116](./08_apollo11_technical_requirements.md#RendezvousOrbitTarget) |
|  | <a id="LVDC"></a>**LVDC** | The Launch Vehicle Digital Computer, in the instrument unit. It controls the Saturn V during the whole flight, from just before liftoff. The computer is the hardware. The flight program runs on it (the part flightProgram). Source: SBS lines 164-166 and A10 lines 1224-1230. |  |



## 4. Flight Software

The flight software is the software that runs on the flight computers. It is a part of the technical layer. The software components are defined in the package `TechnicalSoftwarePackage`. The hardware definitions own the software as parts (for example the part `flightSoftware` of `ApolloGuidanceComputer`).

The model has two groups of flight software.

* **Apollo Guidance Computer (AGC).** Luminary 099 (Luminary 1A) runs on the computer of the Lunar Module. Comanche 055 (Colossus 2A) runs on the computer of the Command Module. The data come from the Apollo 11 source code repository.
* **Launch Vehicle Digital Computer (LVDC).** The source code of the LVDC flight program is lost. **All the elements of this group are assumptions.** The documentation of each element starts with "Assumption:". The group has no size, no count and no other number.


### 4.1 Apollo Guidance Computer Flight Software

| Name | Description | Used in | Applicable Requirements |
|------|-------------|---------|-------------------------|
| <a id="AGCFlightSoftware"></a>**AGCFlightSoftware** | The flight software of an Apollo Guidance Computer (AGC). The computer is the hardware (ApolloGuidanceComputer in TechnicalComponentsPackage). The software runs on it. Each computer carries one program: Comanche 055 in the Command Module and Luminary 099 in the Lunar Module. | ApolloGuidanceComputer.flightSoftware |  |
| <a id="AGCExecutive"></a>**AGCExecutive** | The executive of the AGC flight software. It starts the jobs (programs with a priority) and gives a job a work area in the erasable memory (a VAC area or a core set). When no work area is free, it raises the program alarm 1201 (no VAC area) or 1202 (no core set). Source: EXECUTIVE.agc (OCT 1201 at line 147 and OCT 1202 at line 208 in Luminary099). | Luminary099.executive, Comanche055.executive | [CLR-R119](./08_apollo11_technical_requirements.md#ExecutiveOverloadAlarm) |
| <a id="AGCWaitlist"></a>**AGCWaitlist** | The waitlist of the AGC flight software. It calls a task (a short program) after a delay, which the caller gives in centiseconds. Source: WAITLIST.agc (the description of the program in the file header). | Luminary099.waitlist, Comanche055.waitlist |  |
| <a id="AGCInterpreter"></a>**AGCInterpreter** | The interpreter of the AGC flight software. It runs the interpretive programs: programs that are written in interpretive instructions (for example DLOAD) in place of machine instructions. Source: INTERPRETER.agc (section 1 of the file is the dispatcher). | Luminary099.interpreter, Comanche055.interpreter |  |
| <a id="AGCRestartControl"></a>**AGCRestartControl** | The fresh start and the restart of the AGC flight software. A fresh start initializes the computer. The display program requests it. A restart starts again the programs that ran when the restart happened. Source: FRESH_START_AND_RESTART.agc (the comment before the label GOPROG). | Luminary099.restartControl, Comanche055.restartControl | [CLR-R120](./08_apollo11_technical_requirements.md#RestartProtection) |
| <a id="AGCAlarmHandler"></a>**AGCAlarmHandler** | The alarm and abort routines of the AGC flight software. The routine ALARM turns on the program alarm light and stores the alarm code, but it does not display the code. The routine PRIOLARM displays the alarm code through the display V05N09. The executive calls the routine BAILOUT1 of this module to raise the alarms 1201 and 1202. Source: ALARM_AND_ABORT.agc and EXECUTIVE.agc (lines 145-147 and 204-208 in Luminary099). | Luminary099.alarmHandler, Comanche055.alarmHandler | [CLR-R119](./08_apollo11_technical_requirements.md#ExecutiveOverloadAlarm) |
| <a id="AGCDisplayInterface"></a>**AGCDisplayInterface** | The keyboard and display program of the AGC flight software (the PINBALL program). It runs under the control of the executive and exchanges information between the computer and the operator through the DSKY. The operator gives a verb and a noun: the verb says what the computer must do, and the noun says what the verb acts on. Source: PINBALL_GAME_BUTTONS_AND_LIGHTS.agc (the functional description in the file header). | Luminary099.displayInterface, Comanche055.displayInterface |  |
| <a id="LunarDescentPrograms"></a>**LunarDescentPrograms** | The programs of the Luminary flight software for the lunar landing. THE_LUNAR_LANDING.agc has P63 (braking phase) and P68 (landing confirmation). LUNAR_LANDING_GUIDANCE_EQUATIONS.agc has the flight sequence tables and the guidance equations for the phases BRAKQUAD (P63), APPRQUAD (P64) and VERTICAL (P65, P66 and P67). It also has the monitor of the auto modes (R13) that selects P66 or P67. THROTTLE_CONTROL_ROUTINES.agc has the control of the throttle of the descent engine. | Luminary099.descentPrograms |  |
| <a id="Luminary099"></a>**Luminary099** | The flight software of the Lunar Module: Luminary 1A, build 099. It runs on the AGC of the Lunar Module (the LGC). Source: the README of the Apollo 11 source code repository and the file headers of the directory Luminary099 ("Part of the source code for Luminary 1A build 099"). The directory name Luminary099 is the build number. | ApolloLunarModule.guidanceComputer.flightSoftware | [CLR-R071](./08_apollo11_technical_requirements.md#FlightSoftwareDefectRate) |
| <a id="Comanche055"></a>**Comanche055** | The flight software of the Command Module: Colossus 2A, also named Comanche 055. It runs on the AGC of the Command Module (the CMC). Source: the README of the Apollo 11 source code repository and the file headers of the directory Comanche055 ("Part of the source code for Colossus 2A, AKA Comanche 055"). | ApolloCommandModule.guidanceComputer.flightSoftware | [CLR-R071](./08_apollo11_technical_requirements.md#FlightSoftwareDefectRate) |

The table gives the data of the two programs. The values come from the source code repository and from the octal listings of the programs.

| Program | Program name | Revision | Assembly date | Source files | Source lines | Fixed memory words used |
|---------|--------------|----------|---------------|--------------|--------------|-------------------------|
| **Luminary099** | Luminary 1A | 001 of AGC program LMY99, number 2021112-061 | 1969-07-14 16:27 | 90 | 64838 | 36640 |
| **Comanche055** | Colossus 2A | 055 of AGC program Comanche, number 2021113-051 | 1969-04-01 10:28 | 85 | 65348 | 36598 |

The fixed memory of each computer has 36864 words.


![Luminary099StructureView](../diagrams/Luminary099StructureView.svg)

![Comanche055StructureView](../diagrams/Comanche055StructureView.svg)


### 4.2 Launch Vehicle Digital Computer Flight Program (Assumptions)

The elements of this group are assumptions. The model does not know the flight program from its source code. It knows the program from documents only. The documentation of each element gives the basis of the assumption.

| Name | Description | Used in | Applicable Requirements |
|------|-------------|---------|-------------------------|
| <a id="LVDCFlightProgram"></a>**LVDCFlightProgram** | Assumption: the Launch Vehicle Digital Computer (LVDC) ran a flight program with the modules below. The source code of the program of Apollo 11 is lost, so the repository has none. The page "The Launch Vehicle Digital Computer" of the Virtual AGC project says that the program of Apollo 11 is not available. It names the application modules of the later programs of the Saturn IB and of the Saturn V. It also says that Apollo 10 and Apollo 11 probably flew a program revision that differs from the later general flight program. The model assumes that the program of Apollo 11 had similar modules. The module list is an assumption and is not the real module list. The page also names a preflight program that shared the memory with the flight program. The model does not include it. The model gives no size, count or other number for the program. The sequence of the time bases of the program is documented in TechnicalBehaviorPackage::InstrumentUnitBehavior (the launch sequencer). | LVDC.flightProgram | [CLR-R071](./08_apollo11_technical_requirements.md#FlightSoftwareDefectRate) |
| <a id="LVDCTimeBaseScheduler"></a>**LVDCTimeBaseScheduler** | Assumption: this module starts the time bases of the flight program and times the events of the flight from the start of the latest time base. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page says that the launch vehicle flight evaluation reports divide a mission into the time bases T0 to T9, and that time base T0 is the Guidance Reference Release. The Saturn V Step-by-Step text of the repository also names the time bases as landmarks in the software. | LVDCFlightProgram.timeBaseScheduler |  |
| <a id="LVDCMissionExecutive"></a>**LVDCMissionExecutive** | Assumption: this module controls the order of the other modules of the flight program. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a mission executive and an executive control program among the application modules of the flight programs of later missions. | LVDCFlightProgram.missionExecutive |  |
| <a id="LVDCAccelerometerProcessing"></a>**LVDCAccelerometerProcessing** | Assumption: this module reads the accelerometers of the stable platform and processes the measured values. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists the modules accelerometer read and accelerometer processing among the application modules of the flight programs of later missions. | LVDCFlightProgram.accelerometerProcessing |  |
| <a id="LVDCBoostNavigation"></a>**LVDCBoostNavigation** | Assumption: this module calculates the position and the velocity of the vehicle during the powered flight. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a boost navigation module among the application modules of the flight programs of later missions. The Saturn V Step-by-Step text of the repository says that the LVDC finds the location, the velocity and the orientation of the rocket from the measurements of the stable platform. | LVDCFlightProgram.boostNavigation |  |
| <a id="LVDCTimeTiltGuidance"></a>**LVDCTimeTiltGuidance** | Assumption: this module gives the steering commands of the first part of the flight, before the iterative guidance starts. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a time tilt guidance module among the application modules of the flight programs of later missions. | LVDCFlightProgram.timeTiltGuidance |  |
| <a id="LVDCIterativeGuidance"></a>**LVDCIterativeGuidance** | Assumption: this module calculates the steering commands of the later part of the powered flight with the iterative guidance mode (closed loop guidance). The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists the iterative guidance mode among the application modules. The Saturn V Step-by-Step text of the repository also says that the program has an iterative guidance mode. | LVDCFlightProgram.iterativeGuidance |  |
| <a id="LVDCCutoffLogic"></a>**LVDCCutoffLogic** | Assumption: this module decides when the engines of the stages stop. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a cutoff logic module and cutoff prediction modules for the S-II and the S-IVB among the application modules of the flight programs of later missions. | LVDCFlightProgram.cutoffLogic |  |
| <a id="LVDCSteeringMisalignmentCorrection"></a>**LVDCSteeringMisalignmentCorrection** | Assumption: this module corrects the steering commands for the misalignment of the vehicle. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a steering misalignment correction module among the application modules of the flight programs of later missions. | LVDCFlightProgram.steeringMisalignmentCorrection |  |
| <a id="LVDCMinorLoopSupport"></a>**LVDCMinorLoopSupport** | Assumption: this module supports the short, repeated cycle of the flight program (the minor loop). The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists the modules minor loop support and minor loop error monitor among the application modules of the flight programs of later missions. | LVDCFlightProgram.minorLoopSupport |  |

![LVDCFlightProgramStructureView](../diagrams/LVDCFlightProgramStructureView.svg)


## 5. System of Systems Composition

The Apollo 11 Mission System has these constituent systems:

<a id="Apollo11MissionSystem"></a>**Apollo11MissionSystem**:  A system of systems that consists of the Saturn V launch vehicle, Apollo spacecraft (CSM and LM) and Extravehicular Mobility Units.

**Constituent systems:**

* **Saturn V (SA-506):** Launch vehicle for the ascent from Earth to Trans-Lunar Injection.
* **Apollo Spacecraft (CSM-107 Columbia / LM-5 Eagle):** Crew cabin and lunar lander for the lunar transit, landing, and Earth return.
* **Extravehicular Mobility Units:** Personal life-support systems for operations on the lunar surface.



## 6. Flight Hardware Instances (Apollo 11)

The model assigns these individual hardware items to the Apollo 11 mission:

| Designation | Type | Call Sign |
|-------------|------|-----------|
| **SA-506** | Saturn V Launch Vehicle | — |
| **CSM-107** | Command/Service Module | Columbia |
| **LM-5** | Lunar Module | Eagle |


## 7. System Interfaces

These interfaces define the connections between major subsystems:

* <a id="spacecraftControlPort"></a>**spacecraftControlPort** (PortUsage): A shortcut for the crew. The crew flies the transposition and the docking. The model has no crew behavior, so the sequencer sends the commands to the Command and Service Module.
* <a id="towerJettisonPort"></a>**towerJettisonPort** (PortUsage): A shortcut for the crew. The crew starts the tower jettison. The model has no crew behavior, so the sequencer sends the command to the launch escape system.
* <a id="lowerPort"></a>**lowerPort** (PortUsage): Structural attachment to the forward end of the S-IVB stage. Source: A10 line 3612.
* <a id="cmcToDsky"></a>**cmcToDsky** (InterfaceUsage): The connection of the Command Module Computer to the two DSKY units. Source: SBS lines 4099-4100 and 4260-4263.
* <a id="cmcToImu"></a>**cmcToImu** (InterfaceUsage): The connection of the Command Module Computer to the inertial measurement unit. Source: SBS lines 4371-4397.
* <a id="lgcToDsky"></a>**lgcToDsky** (InterfaceUsage): The connection of the LM Guidance Computer to the DSKY. Source: SBS lines 4099-4100 and 4263-4264.
* <a id="lgcToImu"></a>**lgcToImu** (InterfaceUsage): The connection of the LM Guidance Computer to the inertial measurement unit. Source: SBS lines 4371-4397.
* <a id="upperStagePort"></a>**upperStagePort** (PortUsage): Structural attachment of the instrument unit. Source: A10 line 3612.
* <a id="controlPort"></a>**controlPort** (PortUsage): The IU commands the cutoff and the separation of this stage. The ignition is a ground sequence (A12 line 14433).
* <a id="dskyPort"></a>**dskyPort** (PortUsage): The connection to the display and keyboard unit (DSKY). Source: SBS lines 4099-4100.
* <a id="imuPort"></a>**imuPort** (PortUsage): The connection to the inertial measurement unit (IMU). Source: SBS lines 4371-4397.
* <a id="computerPort"></a>**computerPort** (PortUsage): The connection to the guidance computer.
* <a id="computerPort"></a>**computerPort** (PortUsage): The connection to the guidance computer.
* <a id="stage1ControlPort"></a>**stage1ControlPort** (PortUsage): The control port for the S-IC. The computer controls the stages through the ports of the instrument unit. The part lvdc of SaturnVInstrumentUnit binds this port to the port stage1ControlPort of the unit. Source: SBS lines 164-166 (the LVDC controls the Saturn V throughout its flight).
* <a id="stage2ControlPort"></a>**stage2ControlPort** (PortUsage): The control port for the S-II. See stage1ControlPort.
* <a id="stage3ControlPort"></a>**stage3ControlPort** (PortUsage): The control port for the S-IVB. See stage1ControlPort.
* <a id="PayloadInterfacePort"></a>**PayloadInterfacePort** (PortDefinition): Defines the connection point on the launch vehicle that structurally supports and electrically interfaces with the spacecraft payload before separation.
* <a id="StagingPort"></a>**StagingPort** (PortDefinition): A single definition for a staging interface port, viewed from the 'source' (lower) stage.
* <a id="ControlPort"></a>**ControlPort** (PortDefinition): A single definition for a guidance interface port, viewed from the 'controller' (e.g., Instrument Unit).
* <a id="UmbilicalPort"></a>**UmbilicalPort** (PortDefinition): A single definition for an umbilical port, viewed from the 'supplier' (e.g., Service Module).
* <a id="DockingPort"></a>**DockingPort** (PortDefinition): A symmetric port for docking, where flows can be bidirectional.
* <a id="LMStagingPort"></a>**LMStagingPort** (PortDefinition): A single definition for the Lunar Module staging port, viewed from the 'platform' (Descent Stage).
* <a id="EVAUmbilicalPort"></a>**EVAUmbilicalPort** (PortDefinition): A single definition for the spacesuit umbilical, viewed from the 'supplier' (the PLSS backpack).
* <a id="LaunchEscapeSystemPort"></a>**LaunchEscapeSystemPort** (PortDefinition): Defines the connection point on the Command Module that supports and controls the LES.
* <a id="StagingInterface"></a>**StagingInterface** (InterfaceDefinition): Defines the contract for a connection between two rocket stages.
* <a id="DSKYPort"></a>**DSKYPort** (PortDefinition): A single definition for the port between a guidance computer and a DSKY, viewed from the 'computer' (the AGC). The computer sends the data for the display. The keyboard of the DSKY sends one key code for each key press. Source: SBS lines 4099-4100 and 4260-4264 (the computer talks to the crew through the DSKY), Luminary 099 file INPUT_OUTPUT_CHANNEL_BIT_DESCRIPTIONS.agc (channel 15, key code input from the keyboard of the DSKY).
* <a id="IMUPort"></a>**IMUPort** (PortDefinition): A single definition for the port between a guidance computer and an inertial measurement unit (IMU), viewed from the 'computer' (the AGC). The computer sends commands to the IMU, for example to align it or to torque its gyroscopes. The IMU sends the changes of attitude and motion, and discrete status signals (for example IMU operate and IMU fail). Source: SBS lines 4371-4397, Luminary 099 files INPUT_OUTPUT_CHANNEL_BIT_DESCRIPTIONS.agc (channels 12, 14 and 30) and IMU_MODE_SWITCHING_ROUTINES.agc.
* <a id="GuidanceInterface"></a>**GuidanceInterface** (InterfaceDefinition): Defines the contract for a connection between a controller (IU) and a controlled component (S-IVB).
* <a id="DSKYInterface"></a>**DSKYInterface** (InterfaceDefinition): Defines the contract for the connection between a guidance computer and a DSKY.
* <a id="IMUInterface"></a>**IMUInterface** (InterfaceDefinition): Defines the contract for the connection between a guidance computer and an inertial measurement unit.
* <a id="CSMInterface"></a>**CSMInterface** (InterfaceDefinition): Defines the contract for the umbilical connection between the Command and Service Modules.
* <a id="DockingInterface"></a>**DockingInterface** (InterfaceDefinition): Defines the contract for a symmetric docking connection between two vehicles.
* <a id="LMStagingInterface"></a>**LMStagingInterface** (InterfaceDefinition): Defines the contract for the connection between the two stages of the Lunar Module.
* <a id="EVAInterface"></a>**EVAInterface** (InterfaceDefinition): Defines the contract for the connection between the spacesuit and its life support backpack.
* <a id="LVPayloadInterface"></a>**LVPayloadInterface** (InterfaceDefinition): Defines the contract for the primary connection between the launch vehicle (Instrument Unit) and the spacecraft payload (SLA).
* <a id="LESInterface"></a>**LESInterface** (InterfaceDefinition): Defines the contract for the connection between the Command Module and the Launch Escape System.
