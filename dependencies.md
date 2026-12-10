# Dependency Tree for the Apollo 11 model

## Legend

- **Apollo 11 Model** (subgraph, blue gradient) - Core domain packages with depth-based coloring (dark blue = root, light blue = deeper)
- **Platform Services & Utilities** (subgraph, gray) - Packages that ONLY depend on SysML V2 standards
- **Foundation / Libraries** (subgraph, light cyan) - SysML V2 standard libraries
- Solid arrows → - Core domain dependencies between Apollo 11 packages
- Dashed arrows -.-> - Dependencies on foundation and library packages

---

## Dependency Graph (Mermaid)

```mermaid
flowchart LR
  %% Clusters
  subgraph Model["Apollo 11 Model"]
    AnalysisPackage
    Apollo11MissionExecutionPackage
    AstronautsPackage
    CalculationsPackage
    CapabilitiesPackage
    CoSMAPackage
    ContextPackage
    FunctionSpecificationPackage
    FunctionalRequirementsPackage
    FunctionsPackage
    LogicalComponentsPackage
    MissionPackage
    MissionPhasesPackage
    MissionRequirementsPackage
    MissionSpecificationPackage
    OperationsPackage
    ProgramPackage
    StakeholderNeedsPackage
    StakeholderPackage
    SystemPackage
    SystemSpecificationPackage
    TechnicalBehaviorPackage
    TechnicalComponentsPackage
    TechnicalIndividualsPackage
    TechnicalPortsPackage
    TechnicalRequirementsPackage
  end
  subgraph Utilities["Platform Services & Utilities"]
    CoSMAQuantitiesAndUnitsPackage
    CoSMAViewsPackage
  end
  subgraph Foundation["Foundation / Libraries"]
    NumericalFunctions
    ScalarFunctions
    CollectionFunctions
    ControlFunctions
    Metaobjects
    States
    Parts
    OccurrenceFunctions
    ISQ
    SI
    USCustomaryUnits
    MeasurementReferences
    Quantities
    ScalarValues
    Time
    ModelingMetadata
    ShapeItems
    Views
  end

  AnalysisPackage -.-> SI;
  AnalysisPackage --> MissionRequirementsPackage;
  MissionRequirementsPackage -.-> SI;
  MissionRequirementsPackage -.-> ScalarValues;
  MissionRequirementsPackage -.-> ModelingMetadata;
  MissionRequirementsPackage --> CoSMAPackage;
  CoSMAPackage -.-> NumericalFunctions;
  CoSMAPackage -.-> States;
  CoSMAPackage -.-> MeasurementReferences;
  CoSMAPackage -.-> SI;
  CoSMAPackage -.-> ISQ;
  CoSMAPackage --> CoSMAQuantitiesAndUnitsPackage;
  CoSMAQuantitiesAndUnitsPackage -.-> NumericalFunctions;
  CoSMAQuantitiesAndUnitsPackage -.-> MeasurementReferences;
  CoSMAQuantitiesAndUnitsPackage -.-> SI;
  CoSMAQuantitiesAndUnitsPackage -.-> ISQ;
  CoSMAQuantitiesAndUnitsPackage -.-> Quantities;
  CoSMAPackage -.-> Metaobjects;
  CoSMAPackage -.-> Quantities;
  MissionRequirementsPackage -.-> USCustomaryUnits;
  MissionRequirementsPackage -.-> ISQ;
  MissionRequirementsPackage --> CoSMAQuantitiesAndUnitsPackage;
  AnalysisPackage --> MissionPackage;
  MissionPackage --> FunctionsPackage;
  FunctionsPackage --> MissionRequirementsPackage;
  FunctionsPackage -.-> ScalarValues;
  FunctionsPackage -.-> ModelingMetadata;
  FunctionsPackage --> CoSMAPackage;
  FunctionsPackage -.-> Views;
  FunctionsPackage --> MissionPhasesPackage;
  MissionPhasesPackage --> CoSMAPackage;
  MissionPhasesPackage --> OperationsPackage;
  OperationsPackage --> CoSMAPackage;
  MissionPackage --> ContextPackage;
  ContextPackage -.-> SI;
  ContextPackage -.-> ScalarValues;
  ContextPackage --> CoSMAPackage;
  ContextPackage -.-> USCustomaryUnits;
  ContextPackage --> LogicalComponentsPackage;
  LogicalComponentsPackage --> FunctionsPackage;
  LogicalComponentsPackage --> CoSMAPackage;
  LogicalComponentsPackage -.-> Views;
  ContextPackage -.-> ISQ;
  ContextPackage --> CoSMAQuantitiesAndUnitsPackage;
  MissionPackage -.-> SI;
  MissionPackage --> SystemPackage;
  SystemPackage --> TechnicalIndividualsPackage;
  TechnicalIndividualsPackage --> TechnicalComponentsPackage;
  TechnicalComponentsPackage -.-> SI;
  TechnicalComponentsPackage --> TechnicalPortsPackage;
  TechnicalPortsPackage -.-> ISQ;
  TechnicalPortsPackage -.-> SI;
  TechnicalPortsPackage --> CoSMAQuantitiesAndUnitsPackage;
  TechnicalComponentsPackage --> CoSMAPackage;
  TechnicalComponentsPackage --> LogicalComponentsPackage;
  TechnicalComponentsPackage -.-> ShapeItems;
  TechnicalComponentsPackage --> CoSMAQuantitiesAndUnitsPackage;
  SystemPackage --> TechnicalPortsPackage;
  SystemPackage --> CoSMAPackage;
  SystemPackage -.-> Views;
  SystemPackage --> TechnicalComponentsPackage;
  MissionPackage --> AstronautsPackage;
  AstronautsPackage -.-> ScalarValues;
  AstronautsPackage --> CoSMAPackage;
  AstronautsPackage -.-> Time;
  MissionPackage --> CoSMAPackage;
  MissionPackage --> CapabilitiesPackage;
  CapabilitiesPackage -.-> ModelingMetadata;
  CapabilitiesPackage --> StakeholderNeedsPackage;
  StakeholderNeedsPackage -.-> ModelingMetadata;
  StakeholderNeedsPackage --> CoSMAPackage;
  CapabilitiesPackage --> CoSMAPackage;
  MissionPackage -.-> Views;
  MissionPackage -.-> ISQ;
  MissionPackage --> CoSMAQuantitiesAndUnitsPackage;
  MissionPackage --> MissionPhasesPackage;
  AnalysisPackage --> Apollo11MissionExecutionPackage;
  Apollo11MissionExecutionPackage -.-> Time;
  Apollo11MissionExecutionPackage --> FunctionsPackage;
  Apollo11MissionExecutionPackage -.-> SI;
  Apollo11MissionExecutionPackage --> ContextPackage;
  Apollo11MissionExecutionPackage -.-> OccurrenceFunctions;
  Apollo11MissionExecutionPackage --> SystemPackage;
  Apollo11MissionExecutionPackage --> AstronautsPackage;
  Apollo11MissionExecutionPackage -.-> ScalarValues;
  Apollo11MissionExecutionPackage --> MissionPackage;
  Apollo11MissionExecutionPackage --> CoSMAQuantitiesAndUnitsPackage;
  Apollo11MissionExecutionPackage -.-> ISQ;
  Apollo11MissionExecutionPackage --> TechnicalComponentsPackage;
  Apollo11MissionExecutionPackage --> LogicalComponentsPackage;
  AnalysisPackage --> CoSMAPackage;
  AnalysisPackage --> TechnicalRequirementsPackage;
  TechnicalRequirementsPackage -.-> SI;
  TechnicalRequirementsPackage -.-> ScalarValues;
  TechnicalRequirementsPackage -.-> ModelingMetadata;
  TechnicalRequirementsPackage --> CoSMAPackage;
  TechnicalRequirementsPackage -.-> USCustomaryUnits;
  TechnicalRequirementsPackage -.-> ISQ;
  TechnicalRequirementsPackage --> CoSMAQuantitiesAndUnitsPackage;
  TechnicalRequirementsPackage --> FunctionalRequirementsPackage;
  FunctionalRequirementsPackage -.-> SI;
  FunctionalRequirementsPackage --> MissionRequirementsPackage;
  FunctionalRequirementsPackage -.-> ScalarValues;
  FunctionalRequirementsPackage -.-> ModelingMetadata;
  FunctionalRequirementsPackage --> CoSMAPackage;
  FunctionalRequirementsPackage -.-> USCustomaryUnits;
  FunctionalRequirementsPackage -.-> ISQ;
  FunctionalRequirementsPackage --> CoSMAQuantitiesAndUnitsPackage;
  AnalysisPackage --> CalculationsPackage;
  CalculationsPackage -.-> NumericalFunctions;
  CalculationsPackage -.-> ScalarValues;
  CalculationsPackage -.-> CollectionFunctions;
  CalculationsPackage --> CoSMAPackage;
  CalculationsPackage -.-> ScalarFunctions;
  CalculationsPackage -.-> ControlFunctions;
  CalculationsPackage -.-> Parts;
  CalculationsPackage -.-> ISQ;
  CalculationsPackage --> TechnicalComponentsPackage;
  CalculationsPackage --> CoSMAQuantitiesAndUnitsPackage;
  AnalysisPackage -.-> ISQ;
  AnalysisPackage --> TechnicalComponentsPackage;
  AnalysisPackage --> CoSMAQuantitiesAndUnitsPackage;
  FunctionSpecificationPackage --> FunctionsPackage;
  FunctionSpecificationPackage --> FunctionalRequirementsPackage;
  ProgramPackage --> MissionPackage;
  ProgramPackage --> CoSMAPackage;
  ProgramPackage --> AstronautsPackage;
  MissionSpecificationPackage --> MissionPackage;
  MissionSpecificationPackage --> OperationsPackage;
  MissionSpecificationPackage --> MissionRequirementsPackage;
  StakeholderPackage --> StakeholderNeedsPackage;
  StakeholderPackage --> CoSMAPackage;
  StakeholderPackage --> AstronautsPackage;
  SystemSpecificationPackage --> TechnicalRequirementsPackage;
  SystemSpecificationPackage --> SystemPackage;
  TechnicalBehaviorPackage --> TechnicalComponentsPackage;
  TechnicalBehaviorPackage -.-> SI;
  TechnicalBehaviorPackage -.-> Views;
  TechnicalBehaviorPackage --> TechnicalPortsPackage;


  %% Styling
  classDef foundation fill:#e8f4f8,stroke:#0288d1,stroke-width:2px,color:#01579b
  class NumericalFunctions,ScalarFunctions,CollectionFunctions,ControlFunctions,Metaobjects,States,Parts,OccurrenceFunctions,ISQ,SI,USCustomaryUnits,MeasurementReferences,Quantities,ScalarValues,Time,ModelingMetadata,ShapeItems,Views foundation
  classDef utility fill:#d4d4d4,stroke:#666,stroke-width:2px,color:#333
  class CoSMAQuantitiesAndUnitsPackage,CoSMAViewsPackage utility
  classDef depth0 fill:#0a0e27,stroke:#000,stroke-width:1px,color:#fff
  classDef depth1 fill:#0d47a1,stroke:#000,stroke-width:1px,color:#fff
  classDef depth2 fill:#1565c0,stroke:#000,stroke-width:1px,color:#fff
  classDef depth3 fill:#1976d2,stroke:#000,stroke-width:1px,color:#fff
  classDef depth4 fill:#2196f3,stroke:#000,stroke-width:1px,color:#fff
  classDef depth5 fill:#42a5f5,stroke:#000,stroke-width:1px,color:#fff
  class TechnicalBehaviorPackage,MissionSpecificationPackage,FunctionSpecificationPackage,AnalysisPackage,SystemSpecificationPackage,ProgramPackage,StakeholderPackage depth0
  class MissionRequirementsPackage,Apollo11MissionExecutionPackage,MissionPackage,TechnicalRequirementsPackage,CalculationsPackage depth1
  class ContextPackage,FunctionsPackage,AstronautsPackage,SystemPackage,CoSMAPackage,CapabilitiesPackage,FunctionalRequirementsPackage depth2
  class TechnicalIndividualsPackage,StakeholderNeedsPackage,LogicalComponentsPackage,MissionPhasesPackage depth3
  class TechnicalComponentsPackage,OperationsPackage depth4
  class TechnicalPortsPackage depth5
```

---

## Package Reference Count

This section shows how often each package is referenced in the dependency tree,
sorted from least to most frequently referenced.

- **Apollo11MissionExecutionPackage.sysml** : `1` reference(s)
- **AstronautsPackage.sysml** : `1` reference(s)
- **CalculationsPackage.sysml** : `1` reference(s)
- **CapabilitiesPackage.sysml** : `1` reference(s)
- **CoSMAPackage.sysml** : `1` reference(s)
- **CoSMAQuantitiesAndUnitsPackage.sysml** : `1` reference(s)
- **CollectionFunctions (SysML V2 Standard)** 🟢: `1` reference(s)
- **ContextPackage.sysml** : `1` reference(s)
- **ContextPackage.sysml (re-visited)** : `1` reference(s)
- **ControlFunctions (SysML V2 Standard)** 🟢: `1` reference(s)
- **FunctionalRequirementsPackage.sysml** : `1` reference(s)
- **FunctionalRequirementsPackage.sysml (re-visited)** : `1` reference(s)
- **FunctionsPackage.sysml** : `1` reference(s)
- **LogicalComponentsPackage.sysml** : `1` reference(s)
- **Metaobjects (SysML V2 Standard)** 🟢: `1` reference(s)
- **MissionPackage.sysml** : `1` reference(s)
- **MissionPhasesPackage.sysml** : `1` reference(s)
- **MissionPhasesPackage.sysml (re-visited)** : `1` reference(s)
- **MissionRequirementsPackage.sysml** : `1` reference(s)
- **OccurrenceFunctions (SysML V2 Standard)** 🟢: `1` reference(s)
- **OperationsPackage.sysml** : `1` reference(s)
- **OperationsPackage.sysml (re-visited)** : `1` reference(s)
- **Parts (SysML V2 Standard)** 🟢: `1` reference(s)
- **ScalarFunctions (SysML V2 Standard)** 🟢: `1` reference(s)
- **ShapeItems (SysML V2 Standard)** 🟢: `1` reference(s)
- **StakeholderNeedsPackage.sysml** : `1` reference(s)
- **StakeholderNeedsPackage.sysml (re-visited)** : `1` reference(s)
- **States (SysML V2 Standard)** 🟢: `1` reference(s)
- **SystemPackage.sysml** : `1` reference(s)
- **TechnicalComponentsPackage.sysml** : `1` reference(s)
- **TechnicalIndividualsPackage.sysml** : `1` reference(s)
- **TechnicalPortsPackage.sysml** : `1` reference(s)
- **TechnicalRequirementsPackage.sysml** : `1` reference(s)
- **TechnicalRequirementsPackage.sysml (re-visited)** : `1` reference(s)
- **LogicalComponentsPackage.sysml (re-visited)** : `2` reference(s)
- **MeasurementReferences (SysML V2 Standard)** 🟢: `2` reference(s)
- **Quantities (SysML V2 Standard)** 🟢: `2` reference(s)
- **SystemPackage.sysml (re-visited)** : `2` reference(s)
- **TechnicalPortsPackage.sysml (re-visited)** : `2` reference(s)
- **Time (SysML V2 Standard)** 🟢: `2` reference(s)
- **AstronautsPackage.sysml (re-visited)** : `3` reference(s)
- **FunctionsPackage.sysml (re-visited)** : `3` reference(s)
- **MissionPackage.sysml (re-visited)** : `3` reference(s)
- **MissionRequirementsPackage.sysml (re-visited)** : `3` reference(s)
- **NumericalFunctions (SysML V2 Standard)** 🟢: `3` reference(s)
- **USCustomaryUnits (SysML V2 Standard)** 🟢: `4` reference(s)
- **TechnicalComponentsPackage.sysml (re-visited)** : `5` reference(s)
- **Views (SysML V2 Standard)** 🟢: `5` reference(s)
- **ModelingMetadata (SysML V2 Standard)** 🟢: `6` reference(s)
- **ScalarValues (SysML V2 Standard)** 🟢: `8` reference(s)
- **CoSMAQuantitiesAndUnitsPackage.sysml (re-visited)** : `10` reference(s)
- **ISQ (SysML V2 Standard)** 🟢: `11` reference(s)
- **SI (SysML V2 Standard)** 🟢: `12` reference(s)
- **CoSMAPackage.sysml (re-visited)** : `17` reference(s)


## Circular Dependcies


✅ **No circular dependencies found** - The dependency structure is acyclic.