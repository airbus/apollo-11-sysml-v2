# Changelog

All notable changes to this project are in this file. The newest version is first.

## [1.0.0] - 2026-12-09

### Added

- `analysis def MissionReliabilityAnalysis`. `Apollo11LifecycleReliabilityAnalysis` now specializes it, in the same way as `Apollo11MissionCostAnalysis` specializes `MissionCostAnalysis` (#19).
- GitHub Action that validates the model with the sysml-toolkit (#13, #16).
- Package license metadata (`MPL-2.0`) and the license text in `LICENSES/`.
- Usages of the OMG standard libraries that the model imports: Systems, Quantities and Units, Metadata, and Geometry (SysML), and Semantic, Data Type, and Function (KerML). The URLs pin the `20250201` release.

### Changed

- Removed unused private imports (#14).
- README: the citation now shows the published article (Systems Engineering, volume 29, issue 6, pages 1171-1189, DOI 10.1002/sys.70074).
- `CITATION.cff`: updated to the published article, with the correct repository URL.
- README: corrected the SysML v2 terminology and typos so that it matches the model (#18, #20, #21).

### Fixed

- `MassedComponent::totalMass` can now be redefined (#7).
- `PropelledSpacecraft::specificImpulse` no longer subsets itself (#8).
- Shadowing of `performCrewIngress` by `launchControlCenter` in `Apollo11MissionExecutionPackage` (#9).
- Wrong subsetting in an occurrence (#10).

## [0.0.1] - 2026-02-19

- First version of the model: Program, Purpose, Operational, Functional, Logical and Technical layers, requirements, analyses, and the mission execution.
