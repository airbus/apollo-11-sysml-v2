# Apollo 11 SysML v2

This model represents a comprehensive, multi-layered SysML v2 implementation of the Apollo 11 mission. It demonstrates the application of the CoSMA (Complex System Modeling and Architecting) framework to a complex, real-world SoS. The result is a concrete example of how SysML v2 can be used to create detailed, traceable, and integrated system models. Both the Apollo 11 mission model and the COSMA framework are provided as a dedicated research artifact developed by Airbus Central R&T. The COSMA framework is presented here as representative "scaffolding" required to test the language's expressive power and is not intended to serve as a fully elaborated or universal industrial standard.

![Apollo 11 Launch](https://upload.wikimedia.org/wikipedia/commons/thumb/7/7d/Apollo_11_Launch2.jpg/500px-Apollo_11_Launch2.jpg)

By design, this model is not complete; it is intended to serve as a foundational **scaffold**. We have established the high-level architecture, key components, and primary traceability chains, but deliberately left areas for more detailed expansion. We believe this approach provides a robust starting point without being overly prescriptive, inviting other researchers and practitioners to fill these gaps and complete the model over time.

![Apollo 11 Insignia](https://upload.wikimedia.org/wikipedia/commons/thumb/2/27/Apollo_11_insignia.png/500px-Apollo_11_insignia.png)

We invite researchers, educators, tool vendors, and practitioners to utilize, critique, and contribute to this model.

## License

Refer to [LICENSE](./LICENSE.md) file.

## Contributing

Contributions are what make the open source community such an amazing place to learn, inspire, and create. Any contributions you make are **greatly appreciated**. For detailed contributing guidelines, please see [CONTRIBUTING.md](CONTRIBUTING.md)

# Model Documentation

## 1. Introduction

The model's primary purpose is twofold:

1.  To serve as a substantial, non-trivial case study to evaluate the expressive power, features, and utility of the SysML v2 language against a complex, real-world System-of-Systems (SoS).
2.  To provide a foundational, open-source artifact for the MBSE community, serving as a common reference, an educational resource, and a benchmark for the development of next-generation MBSE tools.

The model is structured using the five-layer CoSMA (Purpose, Operational, Functional, Logical, Technical) framework, which provides a disciplined, layered approach to the system's decomposition. This documentation details the implementation of each layer, the cross-cutting concerns that integrate the model, and the assumptions made during its construction.

## 2. Model Architecture and Methodology

The model's architecture is guided by the CoSMA framework and implemented using a lightweight, standards-compliant approach.

### 2.1. The CoSMA Framework

The CoSMA framework provides a structured abstraction, decomposing the system into five distinct but interconnected layers of concern. This separation allows modelers to address different aspects of the system at the appropriate level of detail.

- **Purpose Layer:** Defines the system's core purpose. It answers the fundamental question: "Why does this system exist?"
- **Operational Layer:** Models the mission from a dynamic, time-based perspective. It answers the question: "When do things happen and in what sequence?"
- **Functional Layer:** Delivers an implementation-agnostic description of the system's required functions. It answers the question: "What does the system need to do?"
- **Logical Layer:** Bridges the functional and physical domains, grouping functions into abstract components. It answers the question: "What abstract parts are responsible for which functions?"
- **Technical Layer:** Represents the concrete physical implementation of the system. It answers the question: "How is the system physically built?"

### 2.2. Implementation Strategy

A core design decision was to rely on standard, built-in SysML v2 features to ensure the model remains tool-agnostic and universally accessible. Rather than creating a heavy, formal profile with user-defined stereotypes or metadata, the model employs a lightweight approach.

A central `CoSMAPackage` contains a library of base definitions for key architectural concepts (e.g., `HardwareComponent`, `Mission`, `Stakeholder`). Elements throughout the model then specialize from these base types using standard subclassification (`:>`). This strategy provides the necessary methodological scaffolding and consistency of the CoSMA framework without modifying the language itself, ensuring any standards-compliant tool can parse and utilize the model.

### 2.3. Resulting Metamodel

Our implementation decisions result in the guiding metamodel that defines the primary element types and the key relationships between them. It is important to note that any visual representation of this metamodel is intentionally simplified for readability; not all relations are shown. The following table provides a complete list of these metamodel elements, their descriptions, and the specific SysML v2 basetype used to implement them.

| Metamodel Element          | Description                                                                                                            | SysML v2 Basetype |
| -------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ----------------- |
| **Program**                | The overarching endeavor, which consists of multiple missions (e.g., the Apollo Program).                              | `part`            |
| **Stakeholder**            | An individual, group, or organization with an interest in the mission (e.g., `NASA`).                                  | `part`            |
| **Concern**                | The high-level interests or worries of a Stakeholder (e.g., "Astronaut Safety").                                       | `item`            |
| **Stakeholder Need**       | A formal requirement derived from a Stakeholder's concern (e.g., `CrewSurvival`).                                      | `requirement`     |
| **Capability**             | A high-level ability required to meet goals and needs (e.g., `HeavyLiftLaunch`).                                       | `part`            |
| **Mission**                | A specific, bounded endeavor within a Program (e.g., `Apollo11Mission`).                                               | `part`            |
| **Goal**                   | The high-level, primary objectives of a Mission (e.g., `goToMoon`).                                                    | `requirement`     |
| **Mission Requirement**    | A high-level requirement that refines a Capability and Goal (e.g., `LunarLanderSoftLandingRequirement`).               | `requirement`     |
| **Mission Specification**  | A container that groups Mission Requirements and links them to the Mission via `satisfy` relationships.                | `requirement`     |
| **Context**                | The environment and external systems in which the Mission System operates.                                             | `part`            |
| **External System**        | A system within the Context, outside the Mission System (e.g., `MissionControl`).                                      | `part`            |
| **Mission System**         | The complete System-of-Systems developed to execute the mission (e.g., `Apollo11MissionSystem`).                       | `part`            |
| **Technical Component**    | A concrete physical or software part of the Mission System (e.g., `ApolloCommandModule`).                              | `part`            |
| **Logical Component**      | An abstract grouping of functions, independent of physical implementation (e.g., `LaunchSystem`).                      | `part`            |
| **Mission Phase**          | A distinct, high-level stage of the mission timeline (e.g., `LaunchPhase`).                                            | `state`           |
| **Operation**              | A high-level activity that occurs during a Mission Phase and is refined by a Function (e.g., `ExecuteLaunchSequence`). | `action`          |
| **Mission Function**       | The top-level function that the Mission performs (e.g., `PerformLunarMission`).                                        | `action`          |
| **Function**               | A specific behavior or task the system must perform (e.g., `ProvideStage1Thrust`).                                     | `action`          |
| **Functional Requirement** | A requirement that specifies a behavior or function (e.g., `Stage1ThrustInitiationRequirement`).                       | `requirement`     |
| **Function Specification** | A container that groups Functional Requirements and links them to Functions via `satisfy` relationships.               | `requirement`     |
| **Technical Requirement**  | A requirement that specifies a technical characteristic of a System Component (e.g., `SICEngineConfiguration`).       | `requirement`     |
| **System Specification**   | A container that groups Technical Requirements and links them to the Mission System via `satisfy` relationships.       | `requirement`     |
| **Mission Report**         | An artifact that describes the outcome of the Mission.                                                                 | `item`            |

## 3. Model Implementation by Layer

The following sections detail the specific implementation of each CoSMA layer within the SysML v2 model.

### 3.1. Purpose Layer

This layer establishes the "why" of the system. It is defined across several packages:

- **`StakeholderPackage`**: Defines the stakeholder categories as `part defs` specializing from the base `Stakeholder` type (e.g., `GovernmentAgency`, `AerospaceCompany`) and the concrete stakeholders as `part` usages (e.g., `NASA`, `Apollo11Crew`). Each stakeholder owns its high-level concerns as `item` usages typed by `Concern`.
- **`StakeholderNeedsPackage`**: Formalizes the stakeholders' concerns into verifiable `requirement defs` (e.g., `<'SHN-N002'> AstronautSafety`).
- **`CapabilitiesPackage`**: Defines the high-level abilities the system must possess as `part defs` (e.g., `HeavyLiftLaunch`, `DeepSpaceHabitationAndLifeSupport`).
- **`ProgramPackage`**: Defines the `ApolloProgram`. It holds Apollo 11 in full detail and the other missions (for example Apollo 1, 4, 7, 8 and 17) as short summaries with a text description and, for some, the crew. The astronauts come from the `AstronautsPackage`.
- **`MissionPackage`**: Defines the `Apollo11Mission` itself. This `part def` contains the primary mission `Goals` (as `requirement defs`) and traces relationships between goals and the capabilities required to achieve them.

### 3.2. Operational Layer

This layer models the "when" of the mission. It is defined in the `MissionPhasesPackage` and the `OperationsPackage`.

- **`MissionPhasesPackage`**: This package defines the 13 major mission phases (e.g., `LaunchPhase`, `PoweredDescentPhase`) as `state defs`. These are composed into a single state machine within the `Apollo11Mission` definition using the `exhibit state` feature. Transitions between phases are explicitly modeled.
- **`OperationsPackage`**: This package defines the high-level operational activities as `action defs` (e.g., `ExecuteTLIBurn`, `PerformLunarEVA`). Each `MissionPhase` state definition contains a `do action` that orchestrates a sequence of these operations, linking the timeline to the mission's activities.

### 3.3. Functional Layer

This layer provides the implementation-neutral "what" of the system, defined in the `FunctionsPackage`.

- A top-level function, `PerformLunarMission`, is defined as an `action def`.
- This top-level function is recursively decomposed into a hierarchy of sub-functions (e.g., `ExecuteOutboundJourney`, `ConductLunarOperations`).
- The decomposition continues to leaf-level functions (e.g., `ProvideStage1Thrust`), which are also `action defs` with specified inputs and outputs.
- Crucially, each leaf-level `Function` uses a `refines` relationship to trace back to a specific `Operation` in the Operational Layer, ensuring all functional behavior directly supports a required operational activity.

### 3.4. Logical Layer

This layer models the abstract "who," allocating functions to implementation-neutral components. This is defined in the `LogicalComponentsPackage`.

- Abstract `part defs` are defined based on their mission role and responsibility, not their physical form (e.g., `LaunchSystem`, `Spacecraft`, `GroundSupportSystem`, `Crew`).
- The SysML v2 `perform` keyword creates the formal, verifiable allocation. Each logical component definition contains a list of functions it must execute. For example, the `LaunchSystem` part definition includes `perform action provideStage1Thrust`, formally linking the logical structure to the functional behavior.
- `Spacecraft` has no function of its own. It groups four logical parts: `CommandServiceModuleSystem`, `LunarModuleSystem`, `GuidanceNavigationAndControlSystem` and `EnvironmentalControlAndPowerSystem`. These parts perform the functions. In the Technical Layer, `ApolloCommandServiceModule`, `ApolloLunarModule` and `ApolloGuidanceComputer` specialize them.

### 3.5. Technical Layer

This layer represents the concrete "how," specifying the physical hardware implementation. It is defined across several packages:

- **`TechnicalComponentsPackage`**: Contains the `part defs` for all physical hardware components (e.g., `SaturnV`, `ApolloCommandModule`, `S-IC`, `'F-1'` engine). These definitions contain key performance parameters as attributes, such as `dryMass`, `maxThrust` (spacecraft modules), `thrustVacuum` (engines), `powerLoad`, and `failureRate`, using the standardized quantities and units library.
- **`TechnicalBehaviorPackage`**: Adds state machines to the hardware of the launch. Section 3.6 describes it.
- **`TechnicalSoftwarePackage`** and **`SoftwareBehaviorPackage`**: Define the flight software that runs on the computers and give it state machines. Section 3.7 describes them.
- **`TechnicalPortsPackage`**: Defines the connection points (`port defs`) and connection contracts (`interface defs`) for the physical hardware. For example, it defines the `DockingPort`, which carries structural loads, electrical power, and telemetry data, and the `DockingInterface`, which connects the `DockingPort`s of two docked vehicles. The `GuidanceInterface` and the `CSMInterface` also have attributes (`telemetryLatency` and `voltageDrop`) and flows. Technical requirements limit these attributes (`CLR-R039` and `CLR-R040`), and the interface usages in the system have postulated values.
- **`TechnicalIndividualsPackage`**: Defines the specific, unique _instances_ of hardware using the `individual part def` keyword. This distinguishes the design of the `SaturnV` (`part def`) from the specific, as-flown vehicle `SA-506` (`individual part def`). The individuals of the launch vehicle, the Command and Service Module and the Lunar Module also hold flight data such as the call sign, the launch date and the launch pad.
- **`AstronautsPackage`**: Defines the astronauts as `individual part defs` that specialize `Astronaut` (for example the Apollo 1 crew and the Apollo 11 crew), with their dates of birth and death where they apply. The `ProgramPackage` links the astronauts to the missions.
- **`SystemPackage`**: Composes the final `Apollo11MissionSystem`. This `SystemOfSystems` definition assembles the specific individuals (e.g., `individual part launchVehicle : 'SA-506'`) and connects them via their defined interfaces.

### 3.6. Technical Behavior

The `TechnicalBehaviorPackage` adds behavior to the hardware of the Technical Layer. It does not change the hardware definitions. Each behavior definition specializes a hardware definition (for example, `SICStageBehavior` specializes `'S-IC'`), adds only the attributes that its state machine needs, and owns a `state def` that it shows with `exhibit state`.

- **Parts with a state machine:** `InstrumentUnitBehavior` (the launch sequencer), `SICStageBehavior`, `SIIStageBehavior`, `SIVBStageBehavior`, `LaunchEscapeSystemBehavior`, `CommandServiceModuleBehavior` and `DescentStageBehavior`. The Command and Service Module has two machines: the transposition (`Stowed`, `Separated`, `Docked`, `Extracted`) and the electrical power states. The descent stage machine (descent engine states) and the electrical power machine do not take part in the sequence before the translunar injection.
- **Commands:** A command is an `item def` of its own (for example `IgniteCommand`, `CutoffCommand`, `TransposeCommand`). Each one fixes the attribute `command` of `StageCommand` to one value of `StageCommandKind`. A transition of a receiver accepts one command type.
- **Sequence:** The launch sequencer sends the commands. The sequence starts at the ignition command of the S-IC (clock 0 s, 8.9 s before liftoff). It covers the ascent, the staging, the first burn of the S-IVB, the translunar injection (TLI) burn, the separation of the Command and Service Module, the docking with the Lunar Module, and the extraction of the docked spacecraft from the S-IVB. The last event is at clock 15428 s.
- **Time:** Each delay of the sequencer is a number in an `accept ... after` trigger. Each number is the difference of two sourced event times. The doc comments name the sources.
- **Assembly:** `LaunchToTLIAssembly` puts the behavior parts together. It connects the instrument unit to each stage through the `GuidanceInterface`, to the Launch Escape System, and to the Command and Service Module (`spacecraftControlPort` to `transpositionPort`).

The behavior has limits. There are no continuous dynamics: thrust and propellant mass do not change with time, and the states assign model values at the events. The propellant dump of the S-IVB and its evasive maneuver after the extraction are not modeled.

### 3.7. Technical Software

The technical layer also has software. The `SoftwareComponent` base type of `CoSMAPackage` is for it. A computer is hardware. The software runs on the computer. The model shows this with a part inside the computer.

- **`ApolloGuidanceComputer`** is a `HardwareComponent`. It has the attribute for the word length, the memory sizes and the part `flightSoftware`. The computer of the Command Module runs `Comanche055` (Colossus 2A). The computer of the Lunar Module runs `Luminary099` (Luminary 1A).
- **`TechnicalSoftwarePackage`** defines the two programs. Both specialize `AGCFlightSoftware`. Each has a few modules as parts: the executive, the waitlist, the interpreter, the restart control, the alarm handler and the display interface. `Luminary099` also has the lunar descent programs. The attributes give the source line count and the number of used fixed memory words. The values come from the public source code of the two programs. The model does not model code. It shows the structure.
- **`SoftwareBehaviorPackage`** adds two state machines to the software. `LunarDescentProgramBehavior` shows the descent programs P63, P64, P66, P67 and P68. `ProgramAlarmBehavior` shows the program alarms 1201 and 1202 and the restart. Each state has a source in its documentation. The state machines have no times, because no source gives them.
- **Interfaces.** The computers have ports. `ApolloGuidanceComputer` has `dskyPort` and `imuPort`. The `DSKYInterface` connects the computer to the DSKY, and the `IMUInterface` connects it to the inertial measurement unit, in the Command Module and in the Lunar Module. The `LVDC` has three stage control ports. Inside the instrument unit, they are bound to the control ports of the stages.
- **Technical requirements** `CLR-R118` (the flight software fits in the fixed memory), `CLR-R119` (the executive raises an alarm when no job area is free) and `CLR-R120` (restart protection) cover the software. They have verification cases (see section 4.4).
- **LVDC.** The Launch Vehicle Digital Computer of the instrument unit runs `LVDCFlightProgram`. The source code of the Apollo 11 program is lost. The model therefore has only assumptions for this program. The modules (for example the time base scheduler, the iterative guidance and the cutoff logic) come from the Virtual AGC page on the LVDC. That page lists the modules of later programs. Every LVDC element starts its documentation with "Assumption:".

## 4. Cross-Cutting Concerns

Several key modeling concepts span multiple layers to integrate the model into a coherent whole.

### 4.1. Requirements and Traceability

A full traceability between layers is a primary objective of the model. This is achieved by separating requirement definitions from their usage, satisfaction and refinement.

- **Requirement Definitions**: All `requirement defs` are centralized in the `Requirements` package, subdivided by domain (e.g., `MissionRequirementsPackage`, `FunctionalRequirementsPackage`). Each requirement is defined only once.
- **Specification Packages**: Traceability is managed in dedicated `Specification` packages (e.g., `MissionSpecificationPackage`). These packages contain `requirement` usages that act as containers, grouping requirements for a specific `subject`.
- **The Traceability Chain**: Inside these specifications, the `satisfy` relationship creates the formal link. For example:
  - A **Mission Requirement** (e.g., `CrewReturnSafetyRequirement`) is satisfied by an **Operation** (e.g., `retrieveCrewAndCM`).
  - A **Functional Requirement** (e.g., `AscentGuidanceRequirement`) is satisfied by a **Function** (e.g., `GuideAscentTrajectory`).
  - A **Technical Requirement** (e.g., `CMHeatShield`) is satisfied by a **Technical Component** (e.g., `ApolloCommandModule`).

The `refines` relationship is also used extensively to trace decomposition, such as a `StakeholderNeed` being refined by a `Capability`, which is in turn refined by a `MissionRequirement`.

The requirements included in this model are **not** the original Apollo 11 historical requirements, but are instead representative examples based on historical data.

### 4.2. Analysis and Calculations

The model is designed to be directly analyzable - at least in parts. This is enabled by two key packages:

- **`CalculationsPackage`**: This package contains reusable, low-level calculations as `calc defs`. These define formal equations, such as `calculateDeltaV` (the Tsiolkovsky rocket equation) and `calculatePowerMargin`.
- **`AnalysisPackage`**: This package defines high-level, verifiable analyses using the `analysis def` keyword. These analyses bind a specific `subject` (a part of the model) to a calculation. For example:
  - The `MissionCostAnalysis` takes the `Apollo11Mission` as its `subject` and uses the `sumCosts` calculation on its cost attributes.
  - The `SystemPowerAnalysis` takes a system (like `Apollo11MissionSystem`) as its `subject` and uses the calculations `rollupPowerGeneration` and `rollupPowerConsumption`, which apply collection functions (`->select`, `->collect`, `->sum`) to its `subparts`, summing their `powerGenerated` and `powerLoad` attributes to find the total power margin.
  - The `Apollo11MissionDeltaVBudgetAnalysis` compares the delta-v that the hardware can give with the delta-v that each burn needs. Each burn has its own calculation with the real mass above the burning stage. The analysis covers the three launch burns, the translunar injection, the lunar orbit insertion, the transearth injection, the landing and the lunar ascent. It uses `calculateDeltaV`.
  - The `Apollo11LifecycleReliabilityAnalysis` specializes `MissionReliabilityAnalysis`. It uses `calculateReliability` for the Command Module, the Service Module and the Lunar Module. The Lunar Module works only from the descent preparation to the lunar docking. The analysis multiplies the three values (series model) and checks the result against the reliability requirement.

This pattern makes analysis a first-class citizen of the model, directly executable by a compliant tool.

### 4.3. Mission Execution

The `Apollo11MissionExecutionPackage` models the _actual_ historical flight, as distinct from the _planned_ operational model.

- An `individual part def` is created for the `Apollo11MissionIndividual`.
- The `timeslice` keyword is used to define key periods and events of the mission (e.g., `liftoff`, `poweredDescent`).
- The `snapshot` keyword is used within a `timeslice` to capture the state of the system's attributes at a specific instant. For example, the `atT0` snapshot records `missionTime = 0 [s]` and `velocity = 0 ['m⋅s⁻¹']`. This creates a verifiable log of the mission's execution.

### 4.4. Verification

The model has one verification case (`verification`) for each requirement usage of the mission, functional and technical levels. The stakeholder needs have no case. There are 292 cases for 298 requirement usages, because 6 cases verify two requirements each. The cases specialize the four verification definitions of `CoSMAPackage` (`InspectionVerification`, `AnalysisVerification`, `DemonstrationVerification` and `TestVerification`). These definitions use the verification method of the standard library.

There are two kinds of case:

- **Placeholder (264 cases).** The case names the requirement and the verification method. It has no expected value and no verdict.
- **Executable (28 cases).** The case has expected values and returns a verdict with `PassIf`. The cases check the analyses, the state machines of the technical behavior and model values against the limits of the requirements. In the executable cases, the observed values are the planned values of the model. They are not results of the real flight.

The table shows which executable cases a tool can decide today. A tool decides a case when it gives the verdict `pass` or `fail`. No case has the verdict `fail` in either tool. The results are for [sysml-toolkit](https://github.com/Open-MBEE/sysml-toolkit) 0.13.0 and [OpenSysML](https://github.com/Open-MBEE/OpenSysML) 0.13.0. A placeholder case has no verdict, so no tool can decide it.

| Case | Verifies | Checks | sysml-toolkit | OpenSysML | OpenSysML with subject |
|------|----------|--------|---------------|-----------|------------------------|
| `vc-hlr-R004` | hlr-R004 | communications uptime and blackout | not decided | not decided | not decided |
| `vc-hlr-R002` | hlr-R002 | landing accuracy (root sum square) | not decided | not decided | pass |
| `vc-hlr-R067` | hlr-R067 | CSM and LM power reserve | not decided | not decided | pass |
| `vc-hlr-R065` | hlr-R065 | mission and translunar coast reliability | not decided | not decided | not decided |
| `vc-flr-R005` | flr-R005, flr-R007 | first stage ignition sequence | not decided | not decided | pass |
| `vc-flr-R009` | flr-R009 | second stage ignition after separation | not decided | not decided | pass |
| `vc-flr-R011` | flr-R011, flr-R012 | third stage first burn and coast | not decided | not decided | pass |
| `vc-flr-R014` | flr-R014, flr-R128 | stage separation command order | not decided | not decided | pass |
| `vc-flr-R019` | flr-R019 | translunar injection burn sequence | not decided | not decided | pass |
| `vc-flr-R021` | flr-R021, flr-R022, flr-R023, flr-R118 | transposition, docking and extraction times | not decided | not decided | pass |
| `vc-flr-R113` | flr-R113 | launch escape tower jettison | not decided | not decided | pass |
| `vc-clr-R001` | clr-R001 | S-IC engine count and thrust | not decided | not decided | pass |
| `vc-clr-R004` | clr-R004 | S-II engine count and thrust | not decided | not decided | pass |
| `vc-clr-R006` | clr-R006 | S-IVB has one engine | pass | pass | pass |
| `vc-clr-R007` | clr-R007 | S-IVB restart states and clocks | not decided | not decided | pass |
| `vc-clr-R008` | clr-R008 | instrument unit has one computer | pass | pass | pass |
| `vc-clr-R009` | clr-R009 | launch sequencer state order and clocks | not decided | not decided | pass |
| `vc-clr-R011` | clr-R011 | launch escape system jettison clock | not decided | not decided | pass |
| `vc-clr-R030` | clr-R030 | CSM transposition, docking and extraction | not decided | not decided | pass |
| `vc-clr-R017` | clr-R017 | CSM power source switch | not decided | not decided | pass |
| `vc-clr-R039` | clr-R039 | guidance telemetry latency below 10 ms | not decided | pass | pass |
| `vc-clr-R040` | clr-R040 | CSM voltage drop below 2 percent | not decided | pass | pass |
| `vc-clr-R057` | clr-R057 | descent engine throttle range | not decided | pass | pass |
| `vc-clr-R115` | clr-R115 | LM ascent delta-v | not decided | not decided | pass |
| `vc-clr-R118` | clr-R118 | flight software fits in the fixed memory | not decided | pass | pass |
| `vc-clr-R119` | clr-R119 | executive overflow alarm response | not decided | not decided | pass |
| `vc-clr-R055` | clr-R055 | S-IC sea-level thrust of 33 MN | pass | pass | pass |
| `vc-clr-R070` | clr-R070 | mission system reliability | not decided | not decided | not decided |

| Tool | pass | fail | not decided |
|------|------|------|-------------|
| sysml-toolkit | 3 | 0 | 25 |
| OpenSysML | 7 | 0 | 21 |
| OpenSysML with subject | 25 | 0 | 3 |

Notes on the results:

- **sysml-toolkit.** The command `sysmlv2 eval` decides a case only when the expected values are in the case definition. In most cases the usage sets them, and the evaluator does not read them there. The evaluator also prints an enumeration value as `<element>`, so a helper expression of the form `verdict == VerdictKind::pass` is needed to read the verdict. The 3 passes come from this helper expression. The command `sysmlv2 verify` ignores verification cases.
- **OpenSysML.** The option `-analysis "<case>"` runs a case and prints the verdict. It decides 7 cases on the model as it is. The other cases have a subject that is not bound in the model.
- **OpenSysML with subject.** The column "OpenSysML with subject" gives the subject on the command line: `-instantiate <definition>` and `-analysis "<case> <definition>"`. The model does not change. The subject is an instance of the behavior definition or of the analysis usage. It is not the individual in `SystemPackage`.
- **Not decided with a subject.** `vc-hlr-R004` stops because the function `max` rejects a quantity in seconds. `vc-hlr-R065` and `vc-clr-R070` stop because the result of `exp` has no decidable class.
- **Change of the expected values.** A test with changed expected values (for example 2 engines for the S-IVB) gives the verdict `fail` in both tools. The verdicts are therefore real.

The helper file for the toolkit holds one attribute for each case:

```sysml
package VHelper {
	private import VerificationCases::*;
	attribute isPass_vc_clr_R006 : ScalarValues::Boolean = SystemVerificationPackage::'vc-clr-R006'::verdict == VerdictKind::pass;
}
```

The commands:

```bash
sysmlv2 eval --lib <sysml.library> <model files> <helper file> VHelper::isPass_vc_clr_R006
sysml <model files> -analysis "SystemVerificationPackage::vc-clr-R006"
sysml <model files> -instantiate TechnicalBehaviorPackage::LaunchToTLIAssembly \
  -analysis "FunctionVerificationPackage::vc-flr-R005 TechnicalBehaviorPackage::LaunchToTLIAssembly"
```

## 5. Assumptions and Estimates

A primary objective of this model is to demonstrate the full breadth of SysML v2, including its powerful analysis capabilities. To this end, the model's architecture and traceability have been rigorously implemented. However, to enable the defined analyses, it was necessary to provide values for various technical and programmatic attributes.

The attribute values in this model fall into two distinct categories:

1.  **Sourced Data:** Values for key performance parameters are based on publicly available, credible sources, such as NASA documentation. This includes mass properties (`dryMass`, `launchMass`), propulsion characteristics (`thrustVacuum`, `specificImpulseVacuum`), stage masses from NASA SP-4029, the F-1 specific impulse at sea level and in vacuum, the flown velocities at the cutoff of each ascent stage, and mission timeline data (`plannedDuration` and the times of the events in the execution package). The doc comment of a value names the source and says if the source is secondary.
2.  **Postulated Data:** A number of attribute values have been estimated or postulated purely to demonstrate the model's analytical functions. These values are not based on historical data.

This distinction is critical. The focus of the model's analyses is on demonstrating the _method_ of calculation and integration, not on producing a historically accurate _result_. The postulated values serve as necessary placeholders to create a complete, analyzable model.

Key areas with postulated data include:

- **`MissionCostAnalysis`**: All cost attributes (`researchAndDevelopmentCost`, `manufacturingCost`, `operationsCost`, `personnelCost`) are notional estimates. Their purpose is to demonstrate the `sumCosts` calculation and the `MissionCostAnalysis` definition.
- **`SystemPowerAnalysis`**: All `powerGenerated` and `powerLoad` values for the various technical components are postulated. Their purpose is to demonstrate the `calculatePowerMargin` calculation and the use of iterative collection functions (`->sum`) in an analysis.
- **`MissionReliabilityAnalysis`**: All `failureRate` attributes are assumed values. Their purpose is to provide the necessary inputs for the `calculateReliability` calculation and the `MissionReliabilityAnalysis` definition.
- **`Apollo11MissionDeltaVBudgetAnalysis`**: The delta-v for the landing (2100 m/s) and the approach speed at the Moon (1000 m/s) are postulated. The loss terms of the ascent (gravity, drag and steering) come from a generic Saturn V reference orbit, not from the Apollo 11 flight. The S-IC uses the mean of its sea-level and vacuum specific impulse. This mean is an assumption. The ascent margin is about -9 m/s, so the constraint of the analysis is false. This result shows the limits of the simple method. It is not a statement about the flight.
- **LVDC flight program**: The source code of the Apollo 11 program is lost. The program and its modules are assumptions, based on the modules of later programs. Their documentation says so.
- **Verification cases**: The observed values of the executable cases are the planned values of the model. A verdict `pass` shows that the model is consistent with the requirement. It is not a test result of the real flight.

Users of this model should be aware of this distinction. While the system architecture and traceability are intended to be robust, the results of any analysis based on postulated data are illustrative only.

## 6. Generated Documents and Diagrams

The folder `docs/` has 12 documents. The folder `diagrams/` has the views of the model as PlantUML (`.puml`) and SVG files. A document generator creates these files from the model. Do not edit them by hand. The documents follow the layers of the model. The Markdown documents link to each other and to the diagrams.

| Document | Content |
|----------|---------|
| `01_apollo11_program.md` | The Apollo Program, the crew, the costs and the other missions |
| `02_apollo11_purpose.md` | Goals, stakeholders, needs and capabilities |
| `03_apollo11_mission_requirements.md` | Mission requirements, with their verification cases |
| `04_apollo11_operations.md` | The mission context, the phases and the operations |
| `05_apollo11_functional_requirements.md` | Functional requirements, with their verification cases |
| `06_apollo11_functional_architecture.md` | The function tree and the allocation of functions |
| `07_apollo11_logical_architecture.md` | The logical components and their allocated functions |
| `08_apollo11_technical_requirements.md` | Technical requirements, the components that satisfy them and their verification cases |
| `09_apollo11_technical_architecture.md` | The hardware, the flight software and the interfaces |
| `10_apollo11_technical_behavior.md` | The state machines of the hardware and of the software |
| `11_apollo11_analyses.md` | The analyses and the calculations |
| `12_apollo11_verification.md` | The verification cases, the requirements that they verify and the coverage |

# Publication and Citation

More details can be found in the article `Fly me to the Moon - Modeling Apollo 11 Using SysML v2`, published in Systems Engineering, volume 29, issue 6, pages 1171-1189 ([DOI](https://doi.org/10.1002/sys.70074)). The preprint version can be found on [ResearchGate](https://www.researchgate.net/publication/400516213_Fly_me_to_the_Moon_-_Modeling_Apollo_11_using_SysML_v2).

If you use this model, please cite it as below.

```bibtex
@article{https://doi.org/10.1002/sys.70074,
author = {Helle, Philipp and Schramm, Gerrit},
title = {Fly me to the Moon - Modeling Apollo 11 Using SysML v2},
journal = {Systems Engineering},
volume = {29},
number = {6},
pages = {1171-1189},
keywords = {Apollo 11, model-based systems engineering (MBSE), SysML v2},
doi = {https://doi.org/10.1002/sys.70074},
url = {https://incose.onlinelibrary.wiley.com/doi/abs/10.1002/sys.70074},
eprint = {https://incose.onlinelibrary.wiley.com/doi/pdf/10.1002/sys.70074},
abstract = {ABSTRACT The finalization of Systems Modeling Language Version 2 (SysML v2) represents a significant advancement for Model-based Systems Engineering (MBSE), offering a formal textual syntax and enhanced semantic precision to manage the complexity of modern systems. However, the practical utility of a new language can only be validated through rigorous application to non-trivial problems. This paper addresses the current scarcity of large-scale, public SysML v2 models by presenting a comprehensive model of the Apollo 11 mission. Using the five-layer CoSMA framework as a structuring guide, we created a detailed, multi-layered representation of this historically significant and complex system. This effort delivers two primary contributions: first, a rigorous evaluation of the expressive power and features of SysML v2 against a real-world case study; and second, the provision of a foundational, open-source artifact for the systems engineering community. The resulting model demonstrates the language's strengths in creating traceable, integrated, and verifiable system specifications. The complete Apollo 11 model is released publicly to serve as a common reference point, an educational resource, and a benchmark for the development of next-generation MBSE tools, thereby accelerating the adoption and maturation of SysML v2.},
year = {2026}
}
```

# Contact

Philipp Helle - philipp.helle@airbus.com
Gerrit Schramm - gerrit.schramm@airbus.com

# References

The following references have been used to build the model.

Mission/Operations/Functions Ontology:

- [A Unified Mission Ontology Based on Systematic Integration of Interdisciplinary Concepts](https://www.mdpi.com/2079-8954/12/12/567)
- [Semantic-based systems engineering for digitalization of space mission design](https://www.frontiersin.org/journals/industrial-engineering/articles/10.3389/fieng.2024.1426074/full)

Apollo/Saturn:

- [Saturn V Step-by-Step](https://www.ibiblio.org/apollo/Documents/Saturn%20V%20Step-by-Step%20Final.pdf)
- [Apollo 11 Guidance Computer source code (Comanche 055 and Luminary 099)](https://github.com/chrislgarry/apollo-11)
- [Virtual AGC: The Launch Vehicle Digital Computer (LVDC)](https://www.ibiblio.org/apollo/LVDC.html)
- [Saturn V: The birth of the moon rocket](https://radschool.org.au/magazines/Vol63/pdf/Saturn%20V.pdf)
- [Apollo 11 Mission Overview](https://www.nasa.gov/history/apollo-11-mission-overview/)
- [Saturn V Flight Manual](https://www.nasa.gov/wp-content/uploads/static/history/afj/ap12fj/pdf/a12_sa507-flightmanual.pdf)
- [Stages to Saturn](https://ntrs.nasa.gov/citations/19970009949)
- [Technical Information Summary - Apollo 11](https://www.nasa.gov/wp-content/uploads/static/history/afj/ap11fj/pdf/a11-techsum.pdf)
- [Apollo 11 Mission Documents](https://www.nasa.gov/history/afj/ap11fj/a11-documents.html)
- [Apollo by the Numbers (NASA SP-4029): Apollo 11 summary](https://www.nasa.gov/wp-content/uploads/static/history/SP-4029/Apollo_11a_Summary.htm)
- [Apollo by the Numbers (NASA SP-4029): ground ignition weights](https://www.nasa.gov/wp-content/uploads/static/history/SP-4029/Apollo_18-19_Ground_Ignition_Weights.htm)
- [Apollo 11 Mission Report](https://www.nasa.gov/wp-content/uploads/static/apollo50th/pdf/A11_MissionReport.pdf)
- [Saturn V Launch Vehicle Flight Evaluation Report, AS-506, Apollo 11](https://www.ibiblio.org/apollo/Documents/lvfea-AS506-Apollo11.pdf)
- [The Apollo 11 Adventure (NARA)](https://www.ibiblio.org/apollo/NARA-SW/TheApollo11Adventure.pdf)
- Humble, Henry and Larson: Space Propulsion Analysis and Design, McGraw-Hill, 1995 (Table 2.10, ascent velocity losses of a generic Saturn V)
- [Nasa Mission As-506 Apollo 11 Owners' Workshop Manual (1969 Including Saturn V, Cm-107, Sm-107, Lm-5)](https://archive.org/details/nasamissionas5060000rile)
- [NASA Saturn V Owners' Workshop Manual: 1967–1973 (Apollo 4 to Apollo 17 & Skylab)](https://www.amazon.de/NASA-Saturn-1967-1973-Apollo-Skylab/dp/0857338285/ref=sr_1_7?__mk_de_DE=%C3%85M%C3%85%C5%BD%C3%95%C3%91&crid=1IDZMV96PHOYP&dib=eyJ2IjoiMSJ9.ZBGK21OMtr-ToowGMq_ziHua6pJYOaCrhCCeOWuXOCt2ikPTXzHdkpBHu1-P6BWoXyPng9-E8Syy3-O-ehcZZBXSdBlHLRYM0EjU-q0Vw6WDuZhjBDQy9k1FP4fvzy36SJsF4gN3APivWTk2WbM3KZc-RQzKPyw8s2XbhsSJ1YtzpSe0Wh8OTW_uZ897crA2KsDljmfQf_E89XO-YZuKwXjXJBmt_cZrSuIxfVPgGSpaZ-2tE6OLTLBSdgXOjKKpDicU1YmsZhjGxNbLJ9X5dGsnQ33OsuVDYCxvsr_xWKo.nw1GZCJG9rQVwpeC7RG5RGMF1vsswLPp46XHcaTAuH8&dib_tag=se&keywords=saturn+v&qid=1752838835&sprefix=saturn+%2Caps%2C114&sr=8-7)
