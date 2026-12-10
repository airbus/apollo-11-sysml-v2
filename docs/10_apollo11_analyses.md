# Apollo 11 Mission: Analyses & Calculations


## 1. Introduction

This document presents the formal parametric analyses and calculation functions defined in the Apollo 11 SysML v2 model. Analyses verify that propulsion, power, mass, reliability, and cost constraints are satisfied. Calculations encode the engineering formulae used to compute each result.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Analysis Definitions

The following reusable analysis definitions are parameterised by subject and can be applied to any compatible mission system.

| Name | Description |
|------|-------------|
| <a id="SystemPowerAnalysis"></a>**SystemPowerAnalysis** | Analysis to calculate the total power generation, load, and margin for a composite system by iterating over its parts. |
| <a id="SystemMassAnalysis"></a>**SystemMassAnalysis** | An analysis to track the total mass of the spacecraft throughout the mission (mass budget). |
| <a id="MissionCostAnalysis"></a>**MissionCostAnalysis** | A budgetary analysis to determine the total financial cost of a mission. |


## 3. Apollo 11 Mission Analyses

The following analyses are instantiated for the Apollo 11 mission and verify that the system meets its engineering constraints.


### <a id="Apollo11MissionSystemPowerAnalysis"></a>Apollo11MissionSystemPowerAnalysis

Runs the iterative power analysis on the entire Apollo 11 Mission System.


### <a id="Apollo11MissionSuccessAnalysis"></a>Apollo11MissionSuccessAnalysis

A top-level analysis to evaluate whether the primary mission objectives were met.


### <a id="Apollo11LifecycleReliabilityAnalysis"></a>Apollo11LifecycleReliabilityAnalysis

An analysis to predict the probability of mission success based on the reliability of critical components over time.


### <a id="Apollo11MissionDeltaVBudgetAnalysis"></a>Apollo11MissionDeltaVBudgetAnalysis

Performs a full delta-v budget analysis for the Apollo 11 mission to verify that the propulsive capabilities of the hardware can meet the demands of the mission trajectory.



## 4. Calculation Definitions

The following calculation functions encode the engineering mathematics used by the analyses above.


### <a id="rollupPowerGeneration"></a>rollupPowerGeneration

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | system | System |
| **out** | result | PowerValue |

**Body:** `(system . subparts)->select{FeatureReferenceExpression}->collect{FeatureReferenceExpression}->sum()`



### <a id="rollupPowerConsumption"></a>rollupPowerConsumption

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | system | System |
| **out** | result | PowerValue |

**Body:** `(system . subparts)->select{FeatureReferenceExpression}->collect{FeatureReferenceExpression}->sum()`



### <a id="calculateTliDeltaV"></a>calculateTliDeltaV

Calculates the required Delta-V for a Hohmann-like Translunar Injection.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | mu_Earth | ForceValue |
| **in** | r_leo | LengthValue |
| **in** | r_apoapsis | LengthValue |
| **out** | deltaV | SpeedValue |

**Body:** `(((mu_Earth * ((2 / r_leo) - (2 / (r_leo + r_apoapsis)))) ^ (1 / 2)) - ((mu_Earth / r_leo) ^ (1 / 2)))`



### <a id="calculateLoiDeltaV"></a>calculateLoiDeltaV

Calculates the required braking Delta-V for Lunar Orbit Insertion from a hyperbolic approach.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | v_inf | SpeedValue |
| **in** | mu_Moon | ForceValue |
| **in** | r_periapsis | LengthValue |
| **out** | deltaV | SpeedValue |

**Body:** `((((v_inf ^ 2) + ((2 * mu_Moon) / r_periapsis)) ^ (1 / 2)) - ((mu_Moon / r_periapsis) ^ (1 / 2)))`



### <a id="sumCosts"></a>sumCosts

Sums the major cost categories to find the total program cost.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | r_d | CurrencyValue |
| **in** | mfg | CurrencyValue |
| **in** | ops | CurrencyValue |
| **in** | personnel | CurrencyValue |
| **out** | total | CurrencyValue |

**Body:** `(((r_d + mfg) + ops) + personnel)`



### <a id="calculateReliability"></a>calculateReliability

Calculates the reliability of a component over time using the exponential failure distribution.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | failureRate | FrequencyValue |
| **in** | missionTime | DurationValue |
| **out** | reliability | RatioValue |

**Body:** `(eulerNumber ^ -(failureRate * missionTime))`



### <a id="evaluateMissionSuccess"></a>evaluateMissionSuccess

Evaluates the overall mission success based on the achievement of primary objectives.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | crewSafe | Boolean |
| **in** | landed | Boolean |
| **in** | samplesReturned | Boolean |
| **in** | instrumentsDeployed | Boolean |
| **out** | isSuccess | Boolean |

**Body:** `(((crewSafe and FeatureReferenceExpression) and FeatureReferenceExpression) and FeatureReferenceExpression)`



### <a id="calculateMassBudgetStep"></a>calculateMassBudgetStep

Calculates the remaining mass of a vehicle after a mission event.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | initialMass | MassValue |
| **in** | propellantUsed | MassValue |
| **in** | jettisonedMass | MassValue |
| **out** | finalMass | MassValue |

**Body:** `((initialMass - propellantUsed) - jettisonedMass)`



### <a id="calculatePowerMargin"></a>calculatePowerMargin

Calculates the difference between available power and the sum of all electrical loads.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | sourcePower | PowerValue |
| **in** | totalLoadPower | PowerValue |
| **out** | powerMargin | PowerValue |

**Body:** `(sourcePower - totalLoadPower)`



### <a id="calculateDeltaV"></a>calculateDeltaV

Calculates the maximum change in velocity a stage can provide using the Tsiolkovsky Rocket Equation.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | isp | SpecificImpulseValue |
| **in** | g0 | AccelerationValue |
| **in** | m0 | MassValue |
| **in** | mf | MassValue |
| **out** | deltaV | SpeedValue |

**Body:** `((isp * g0) * (m0 / mf)->naturalLogarithm())`



### <a id="calculateLaunchStageDeltaV"></a>calculateLaunchStageDeltaV

Calculates the delta-v provided by a launch stage (like S-IC or S-II) carrying an upper stack.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | stage | RocketStage |
| **in** | payloadStack | HardwareComponent |
| **out** | deltaV | SpeedValue |

**Body:** `isp->calculateDeltaV{initialMass}`



### <a id="calculateSpacecraftBurnDeltaV"></a>calculateSpacecraftBurnDeltaV

Calculates the delta-v provided by a self-propelled spacecraft (CSM or LM stages).

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | spacecraft | PropelledSpacecraft |
| **out** | deltaV | SpeedValue |

**Body:** `isp->calculateDeltaV{initialMass}`



### <a id="sumGrossMass"></a>sumGrossMass

A utility to sum the gross (fully fueled) mass of a set of components.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | components | HardwareComponent |
| **out** | totalMass | MassValue |

**Body:** `(components . (mass + (subcomponents . (mass + (subcomponents . (mass + (subcomponents . (mass + (subcomponents . (mass + (subcomponents . (mass + (subcomponents . (... + ...))->sum()))->sum()))->sum()))->sum()))->sum()))->sum()))->sum()`



### <a id="sumDryMass"></a>sumDryMass

A utility to sum the dry mass of a set of components.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | components | FuelledComponent |
| **out** | totalMass | MassValue |

**Body:** `(components . dryMass)->sum()`




## 5. Key Engineering Margins

The delta-V budget analysis verifies that the propulsive capability of each mission stage exceeds the required delta-V for each manoeuvre. All margins must be positive for the mission to be feasible.

| Manoeuvre | Required (m/s) | Stage |
|-----------|---------------|-------|
| Earth ascent to LEO | 9 400 | S-IC + S-II |
| Trans-Lunar Injection | ~3 140 (Hohmann) | S-IVB |
| Lunar Orbit Insertion + TEI | ~2 000 | Service Module SPS |
| Powered descent | 2 100 | LM Descent Stage |
| Lunar ascent | 1 870 | LM Ascent Stage |

> *Margin computations (Tsiolkovsky rocket equation applied to each stage) are evaluated parametrically within the SysML v2 model. Refer to `AnalysisPackage::Apollo11MissionDeltaVBudgetAnalysis` for the computed margins and verification status.*


## 6. Verification Constraints

The following assert constraints are evaluated within the analysis cases. All constraints must hold for the mission model to be internally consistent.

| Analysis | Constraint |
|----------|-----------|
| SystemPowerAnalysis | `powerMargin > 0 W` |
| Apollo11MissionSuccessAnalysis | `overallMissionSuccess = true` |
| Apollo11MissionDeltaVBudgetAnalysis | `ascentMargin > 0 m/s` AND `tliMargin > 0 m/s` AND `loiMargin > 0 m/s` AND `landingMargin > 0 m/s` AND `ascentMargin_lunar > 0 m/s` |
