# Changelog

All notable changes to this project are in this file. The newest version is first.

## [1.1.0] - 2026-12-17

### Added

- Verification cases: one for each of the 298 requirement usages (mission, functional and technical). 28 cases have expected values and a verdict. The four verification definitions are in `CoSMAPackage`.
- Flight software on the technical layer: `Luminary099` and `Comanche055` run on the guidance computers. The LVDC has a flight program, and its documentation marks all of it as assumptions. State machines for the lunar descent programs and the program alarms 1201 and 1202.
- Ports and interfaces for the guidance computers (DSKY and inertial measurement unit) and for the LVDC stage control.
- Requirements CLR-R118 to CLR-R120 for the flight software, with verification cases.
- Views for the new software packages. New generated document `docs/12_apollo11_verification.md`. README sections on the software, the verification cases and the generated documents.

### Changed

- The state machines of `TechnicalBehaviorPackage` are inline `exhibit state` usages.
- Typing and unit fixes: `RatioValue` for the reliability attributes, a reference unit for the `'%'` unit, and dates with a time part in `AstronautsPackage`.
- The minimum thrust of the descent engine is 4.39 kN (10 percent of the maximum thrust), as CLR-R057 asks.
- `apollo11MissionIndividual` has the multiplicity `[1]`.

## [1.0.0] - 2026-12-11

### Added

- `analysis def MissionReliabilityAnalysis`. `Apollo11LifecycleReliabilityAnalysis` now specializes it, in the same way as `Apollo11MissionCostAnalysis` specializes `MissionCostAnalysis` (#19).
- GitHub Action that validates the model with the sysml-toolkit (#13, #16).
- Package license metadata (`MPL-2.0`) and the license text in `LICENSES/`.
- Usages of the OMG standard libraries that the model imports: Systems, Quantities and Units, Metadata, and Geometry (SysML), and Semantic, Data Type, and Function (KerML). The URLs pin the `20250201` release.
- Abort, launch escape jettison and program alarm response: 3 operations, 3 functions and the functional requirements FLR-R113 to FLR-R115.
- Mission reliability check: the Lunar Module duty time comes from the timeline, and the analysis compares the result with the reliability requirement.
- `specificImpulseSeaLevel` for the F-1 engine.
- New CoSMA units and quantities: gravitational parameter, ratio rate (`'%/h'`), `'kB/d'`, `'kg/d'`, and the function `exp`.
- Source notes (as `doc` comments) next to values that come from NASA SP-4029, the Apollo 11 Mission Report and other documents. Values without a source are marked as postulated placeholders.
- `TechnicalBehaviorPackage`: state machines from launch to the extraction of the docked spacecraft from the S-IVB, with the TLI burn, the transposition and the docking.
- Interface flows and the attributes `telemetryLatency` and `voltageDrop` on `GuidanceInterface` and `CSMInterface`. CLR-R039 and CLR-R040 have a constraint. The Apollo 11 individuals have call sign, launch date and pad.
- Technical parts for engine and stage data, spacecraft sub-parts, avionics, the ground segment, EMU and surface equipment, and stage batteries.
- New operations (Earth orbit checkout, LOI circularization, descent orbit insertion), 15 functions, the requirements FLR-R116 to R130 and HLR-R070 to R079, and 15 timeline events.
- Analyses for power and energy per phase, reliability per phase, communications availability and landing accuracy. A mass check against the Apollo 10 weight table.
- Four technical requirements have constraints, and R055 is bound to the S-IC thrust.

### Changed

- Removed unused private imports (#14).
- GitHub Action: updated the sysml-toolkit from v0.10.2 to v0.13.1 (#17).
- README: the citation now shows the published article (Systems Engineering, volume 29, issue 6, pages 1171-1189, DOI 10.1002/sys.70074).
- `CITATION.cff`: updated to the published article, with the correct repository URL.
- README: corrected the SysML v2 terminology and typos so that it matches the model (#18, #20, #21).
- The logical component `Spacecraft` is split into four: Command and Service Module, Lunar Module, guidance and control, and environment and power. `Mission.goals` is optional (0..\*).
- The delta-v budget analysis has one calculation per burn with the real mass above the burning stage. It adds the first S-IVB burn and gives LOI and TEI separate margins.
- The ascent requirement is the orbital velocity minus the Earth rotation gain plus the ascent losses (9221 m/s). The S-IC uses the mean of its sea-level and vacuum specific impulse. The ascent margin is about -9 m/s and the constraint of the analysis is false.
- The S-IVB masses come from NASA SP-4029 (dry 12,024 kg, propellant 107,095 kg).
- 22 mission times in the execution package use the Apollo 11 values.
- The analyses use Apollo 11 objects as subjects. The mass roll-up binds `mass` in the assemblies.
- The 11 mission requirements now refine a goal.
- Requirement values: R003 (76 h), R068 (launch window of 4 h 22 min), R055 (33.0 MN), R058 (460 s), R063 (touchdown speeds), R051 (5.0 psi), R086 (0.6 s), CLR-R115 (1850 m/s). Texts: R004 (far-side passes), R007 (only the seismic package transmits data), R059 (temperature range and duration).
- R060, R064, R068, R069 and R088 use quantities that fit their meaning (temperature difference, rates, speed).
- Heat shield temperature 3033.15 K (was 2760 K). Propellant left at landing 349.27 kg (was 45 kg). Cabin state at hatch closure and two space suits at the start of the EVA.
- Crew data in the execution snapshots is in sibling snapshots. This removes 10 lint warnings.
- Ground facilities are technical parts. Each one specializes one of five logical components, which replace the single `GroundSupportSystem` allocation.
- Five duplicate functional requirements (FLR-R095, R096, R097, R099, R100) are removed. Their links point to the earlier requirements.
- 23 technical requirements are linked in the specification, and about 30 `satisfy` links point to sub-parts.
- Renamed: `PlanetaryProtection` (capability) to `PlanetaryProtectionPractice`, `SLALMDeployment` to `SLAPanelJettisonLMRelease`, `PressureSuiteAssembly` to `PressureGarmentAssembly`, `requiredCapabilites` to `requiredCapabilities`, `ProvideIndividualLifesupport` to `ProvideIndividualLifeSupport`, `atCSLMDocking` to `atCSMLMDocking`.
- The root file `Apollo11Model.sysml` is removed. Every file is a top-level package, and the tools read all files as one model.

### Fixed

- `MassedComponent::totalMass` can now be redefined (#7).
- `PropelledSpacecraft::specificImpulse` no longer subsets itself (#8).
- Shadowing of `performCrewIngress` by `launchControlCenter` in `Apollo11MissionExecutionPackage` (#9).
- Wrong subsetting in an occurrence (#10).
- `ln` had two inputs, `mu` had the type force, and the Euler number was not the number e. `lm` was not declared and resolved to the SI unit lumen.
- About 35 false `satisfy` links in the specifications were re-pointed, widened or removed. Duplicate links were removed.
- The `CrewStatus` flow in the function layer.
- Wrong refinement links of 9 functional requirements, and `GuideAscentTrajectory` now refines `ExecuteLaunchSequence`.
- Text damage, typos and wrong unit exactness for standard gravity.
- Dates of death of the Apollo astronauts: James Lovell is added, and the dates of Wally Schirra (2007-05-02) and Ronald Evans (1990-04-06) follow the NASA biographies.

## [0.0.1] - 2026-02-19

- First version of the model: Program, Purpose, Operational, Functional, Logical and Technical layers, requirements, analyses, and the mission execution.
