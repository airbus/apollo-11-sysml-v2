# Apollo 11 Mission: Analyses & Calculations


## 1. Introduction

This document presents the parametric analyses and calculation functions of the Apollo 11 SysML v2 model. The analyses verify that the propulsion, power, mass, reliability and cost constraints hold. The calculations encode the engineering formulae that compute each result.

The verification cases of the model are in [12_apollo11_verification.md](./12_apollo11_verification.md). A case with the method Analyze verifies a requirement by a calculation or by a model run, as the analyses of this document do.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Analysis Definitions

These reusable analysis definitions take a subject as parameter. They apply to any compatible mission system.

| Name | Description |
|------|-------------|
| <a id="SystemPowerAnalysis"></a>**SystemPowerAnalysis** | Analysis to calculate the total power generation, load, and margin for a composite system by iterating over its parts. The constraint follows requirement HLR-R067. It needs a power margin of at least 25 % of the total load. The requirement names an energy reserve. This analysis has power data only, so the power margin is a substitute for it. The subject must be one power domain: a system whose parts share one power bus. The power analysis of the Apollo 11 mission is split by power domain (launch vehicle, CSM and LM): see PowerEnergyPerPhaseAnalysis. |
| <a id="SystemMassAnalysis"></a>**SystemMassAnalysis** | An analysis to track the total mass of the vehicle stack through the launch (mass budget). The step calculation gives the mass after a burn. The analysis compares the model mass with the reference masses of the weight table of the AS-505 Saturn V (Apollo 10), source: NASA Saturn V Technical Information Summary AS-505 (A10), lines 1610-1660, approximate values. The reference values come from the stage attributes massAtIgnition and massAtCutoff. The model mass is the total mass of all parts on the stack. The check allows a deviation of 5 percent. Only the events with a clear value in the text copy of A10 are in the check: S-IC ignition (6,492,800 lb), S-IC outboard engine cutoff (1,839,700 lb) and S-II ignition (1,459,300 lb). The other values of the table (S-II cutoff, S-IVB ignition and cutoff, S-IVB restart, translunar injection) lost the alignment of their numbers in the text copy and are not used. The mass of the model is not changed to fit a reference value. A result outside 5 percent is a finding of the check, not an error of the analysis. The model is within 5 percent at S-IC ignition and at S-II ignition. At S-IC cutoff the model is outside 5 percent, so the cutoff result is reported and not asserted. |
| <a id="MissionPhaseDurations"></a>**MissionPhaseDurations** | The duration of each of the 13 mission phases, read from the execution timeline of Apollo 11. A phase window starts at the first event of the phase and ends at the first event of the next phase. The windows are contiguous. Assumptions for the boundaries: the preparation window starts at the start of the crew ingress. The launch phase ends at the insertion into the parking orbit, because the TLI phase includes the check-out in the parking orbit. The recovery window ends at the last event of the timeline. The phase boundaries are the choice of this analysis, not a result of the mission phase definition. |
| <a id="MissionReliabilityAnalysis"></a>**MissionReliabilityAnalysis** | An analysis to predict the probability of mission success based on the reliability of the components of a mission. |
| <a id="MissionCostAnalysis"></a>**MissionCostAnalysis** | A budgetary analysis to determine the total financial cost of a mission. |
| <a id="PowerEnergyPerPhaseAnalysis"></a>**PowerEnergyPerPhaseAnalysis** | Analysis of the electrical power and energy of Apollo 11 in each mission phase. It supports requirement HLR-R067 (power availability with a minimum energy reserve of 25 percent). The power roll-up is split by power domain. A domain does not use the power of another domain. The domains are the launch vehicle, the CSM and the LM. The CSM and the LM domains use the postulated powerGenerated and powerLoad values of the model. The energy of a domain in a phase is the constant power times the phase duration. The domain is active only in the phases where it flies. The launch escape system load (50 W) is added to the CSM load in the launch phase. The launch vehicle domain has one load with a value: the instrument unit (powerLoad, postulated). The StageBattery parts have no power value, because the sources give voltage and capacity only. The domain is thus checked with energy: the stored energy of the three instrument unit batteries (28 V, 350 Ah each, source A10 lines 3866-3876) against the load energy of the instrument unit in the launch and TLI phases. The batteries of the stages are not in the check: no source gives the load of the stage systems. Assumptions (postulated): the CSM is on in the phases launch to reentry, the LM from the descent preparation to the docking, the instrument unit in the launch and TLI phases. The preparation and the recovery phase use ground power or external power and are not in the check. The LM batteries have a limited capacity in the real flight. The model has no capacity value, so the LM available energy is an upper limit. The assert checks a positive margin in each domain, as the plan asks. The requirement asks for 25 percent reserve. The output csmReserveMeetsRequirement shows this check for the CSM domain: it is false with the postulated values (reserve 20 percent of the load). This is a result of the placeholder values, not of the real flight. Expected values (independent calculation with the same inputs): CSM margin 500 W, reserve 20.0 percent of the load, load energy 1757.8 MJ, available energy 2109.3 MJ. LM margin 800 W, reserve 36.4 percent, load energy 221.2 MJ, available energy 301.7 MJ. Launch vehicle: stored energy 105.84 MJ (29.4 kWh), load energy 6.94 MJ, margin 98.90 MJ. The result is not history. |
| <a id="ReliabilityPerPhaseAnalysis"></a>**ReliabilityPerPhaseAnalysis** | Analysis of the reliability of the Apollo 11 hardware in each mission phase. It supports requirement HLR-R065 (critical system availability). The requirement has no number, so the analysis has no pass or fail limit. The reliability of a phase is the product of the reliabilities of the units that are on in the phase, each over its time on duty (exponential model, series). The units are the instrument unit (launch and TLI phases), the launch escape system (until the tower jettison), the CSM (launch to splashdown; the Command Module alone in the reentry phase after the separation of the Service Module), and the LM (descent preparation to docking). The preparation and the recovery phase have no unit on duty and are not in the check. The failure rates are postulated placeholders of the model. The mission value is the product of the 11 phase values. It is close to the value of Apollo11LifecycleReliabilityAnalysis (0.999163): that analysis uses the planned duration of 195.3 h for the CM and the SM, this analysis uses the phase windows of the timeline and the Command Module alone in the reentry phase. Expected values (independent calculation with the same inputs): launch 0.999998343, TLI 0.999965243, translunar coast 0.999749616, LOI 0.999915003, descent preparation 0.999978087, powered descent 0.999998113, surface 0.999805566, ascent and rendezvous 0.999941146, TEI 0.999999853, transearth coast 0.999792181, reentry 0.999999266. Mission value 0.999142707. The result is not history. |
| <a id="CommunicationsAvailabilityAnalysis"></a>**CommunicationsAvailabilityAnalysis** | Analysis of the communication uptime of the Apollo 11 mission. It supports requirement HLR-R004 (uptime of at least 95 percent and no blackout of more than 10 minutes). The planned loss of signal behind the Moon is not a blackout in the requirement and is not counted. The uptime is one minus the total of the unplanned blackouts divided by the planned mission duration (195.3 h, from the model). The sources name a communications blackout at the reentry (Chariots for Apollo, line 17106) but give no duration. They give no value for the other gaps. The two blackout durations are thus postulated placeholders: they are inputs of the usage. The analysis does not model the ground stations. Expected values for the usage (independent calculation with the same inputs): total blackout 480 s, longest blackout 300 s, uptime 0.99931729 (99.93 percent). The result is not history. |
| <a id="LandingAccuracyAnalysis"></a>**LandingAccuracyAnalysis** | Analysis of the accuracy of the lunar landing. It supports requirement HLR-R002 (landing inside the landing zone, deviation of not more than 1000 m). The analysis combines three independent position errors with the root sum square: the navigation error at the start of the powered descent, the dispersion of the automatic guidance, and the horizontal repositioning of the crew with manual control. The sources in the repository give no values for the navigation error and the guidance dispersion. They are postulated placeholders: they are inputs of the usage. The repositioning distance uses the 200 m of requirement FLR-R092 (manual piloting within +/- 200 m). The touchdown speeds of HLR-R002 are not in the analysis, because no source and no model value gives them. Expected value for the usage (independent calculation with the same inputs): deviation 538.5 m (limit 1000 m). The result is not history. |


## 3. Apollo 11 Mission Analyses

These analyses apply to the Apollo 11 mission. They verify that the system meets its engineering constraints.


### <a id="apollo11MassBudgetAnalysis"></a>apollo11MassBudgetAnalysis

Runs the mass budget for the launch of Apollo 11. The model mass at S-IC ignition is the sum of the gross masses of all parts on the stack (all three stages, the instrument unit, the launch escape system, the adapter, the CSM and the LM). The S-IC burns all its propellant. The model mass at S-IC cutoff is thus the ignition mass minus the S-IC propellant. At S-II ignition the S-IC is gone: the model mass is the sum for the stack without the S-IC. Expected values (independent calculation with the same inputs): model mass at S-IC ignition 2,865,659 kg (6,317,697 lb), reference 6,492,800 lb, deviation -2.70 percent (within 5 percent). Model mass at S-IC cutoff 788,659 kg (1,738,695 lb), reference 1,839,700 lb, deviation -5.49 percent (OUTSIDE 5 percent). Model mass at S-II ignition 651,659 kg (1,436,662 lb), reference 1,459,300 lb, deviation -1.55 percent (within 5 percent). The cutoff difference has a plausible cause: the reference weight at cutoff includes the S-IC residual propellant and the model burns all propellant. The model masses are not changed.


### <a id="Apollo11MissionSuccessAnalysis"></a>Apollo11MissionSuccessAnalysis

A top-level analysis to evaluate whether the primary mission objectives were met. The subject is the Apollo 11 mission individual. The four input values are set by hand in time slices of the individual. They are not derived from measured data.


### <a id="Apollo11LifecycleReliabilityAnalysis"></a>Apollo11LifecycleReliabilityAnalysis

An analysis to predict the probability of mission success based on the reliability of critical components over time. The CM and the SM work for the planned mission duration. The LM works from the descent preparation to the lunar docking. The time comes from the execution timeline. The mission reliability is the product of the three values (series model). The failure rates are postulated values.


### <a id="Apollo11MissionDeltaVBudgetAnalysis"></a>Apollo11MissionDeltaVBudgetAnalysis

Performs a delta-v budget analysis for the Apollo 11 mission. It checks that the propulsive capability of the hardware can meet the demand of each burn. Each burn has its own calculation with the real mass at that burn. Assumptions: The stage masses include the propellant. A burn uses all propellant that the calculation names. The S-II and S-IVB burns use the vacuum specific impulse for the complete burn. The S-IC burns from sea level into near vacuum. Its calculation uses the mean of the sea-level and the vacuum specific impulse of the F-1. This mean is an assumption. The real mean value depends on the trajectory. The calculations do not include gravity loss, drag loss or steering loss. The ascent requirement adds them to the orbital velocity: required = orbital velocity - Earth rotation gain + ascent losses. The three losses come from a generic Saturn V reference orbit (176 km, 28.5 degrees). The sources do not give a back-pressure loss. The mean specific impulse of the S-IC takes it into account. For a check: the flown velocity gain of the first three burns is 7382.6 m/s (inertial velocity 7791.2 m/s at S-IVB cutoff minus 408.6 m/s at liftoff, NASA SP-4029). The ideal capability with vacuum specific impulse is 9457 m/s. The implied total loss is thus 2074 m/s. The generic losses (1817 m/s) plus the back-pressure estimate of the S-IC (about 244 m/s) give 2061 m/s, 0.6 percent less. The launch escape system is on the stack during the S-IC burn. It is not on the stack for the S-II burn. In the real flight the crew jettisons it about 35 s after S-II ignition. The instrument unit stays on the S-IVB for both S-IVB burns. The S-IVB first burn (orbit insertion) uses 57,252 lb of LOX and 11,900 lb of fuel. Source: Saturn V Step-by-Step, S-IVB cutoff at +11m 39.6s. The TLI burn uses the remaining S-IVB propellant. The LOI and TEI burns each use the full service module propellant. The two burns share this propellant in the real flight. Each margin is thus an upper limit for one burn alone. The LM descent burn carries the ascent stage. The LM ascent burn carries no payload.


### <a id="apollo11PowerEnergyPerPhaseAnalysis"></a>apollo11PowerEnergyPerPhaseAnalysis

Runs the power and energy analysis on the Apollo 11 mission individual. The phase windows come from the execution timeline. All load and generation values are postulated placeholders of the model. The result is not history.


### <a id="apollo11ReliabilityPerPhaseAnalysis"></a>apollo11ReliabilityPerPhaseAnalysis

Runs the reliability analysis per phase on the Apollo 11 mission individual. The failure rates are postulated placeholders of the model. The result is not history.


### <a id="apollo11CommunicationsAvailabilityAnalysis"></a>apollo11CommunicationsAvailabilityAnalysis

Runs the communications availability analysis on the Apollo 11 mission individual. Both blackout durations are postulated placeholders. The result is not history.


### <a id="apollo11LandingAccuracyAnalysis"></a>apollo11LandingAccuracyAnalysis

Runs the landing accuracy analysis on the Apollo 11 mission individual. The navigation error and the guidance dispersion are postulated placeholders. The result is not history.



## 4. Calculation Definitions

These calculation functions encode the engineering mathematics of the analyses above.


### <a id="rollupPowerGeneration"></a>rollupPowerGeneration

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | system | System |
| **out** | result | PowerValue |

**Body:** `system.subparts->select {in sys : Part; sys istype PowerProvider}->collect {in sys : PowerProvider; sys.powerGenerated}->sum()`



### <a id="rollupPowerConsumption"></a>rollupPowerConsumption

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | system | System |
| **out** | result | PowerValue |

**Body:** `system.subparts->select {in sys : Part; sys istype PowerConsumer}->collect {in sys : PowerConsumer; sys.powerLoad}->sum()`



### <a id="calculateTliDeltaV"></a>calculateTliDeltaV

Calculates the required Delta-V for a Hohmann-like Translunar Injection.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | mu_Earth | GravitationalParameterValue |
| **in** | r_leo | LengthValue |
| **in** | r_apoapsis | LengthValue |
| **out** | deltaV | SpeedValue |

**Body:** `(mu_Earth * (2 / r_leo - 2 / (r_leo + r_apoapsis))) ^ (1 / 2) - (mu_Earth / r_leo) ^ (1 / 2)`



### <a id="calculateLoiDeltaV"></a>calculateLoiDeltaV

Calculates the required braking Delta-V for Lunar Orbit Insertion from a hyperbolic approach.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | v_inf | SpeedValue |
| **in** | mu_Moon | GravitationalParameterValue |
| **in** | r_periapsis | LengthValue |
| **out** | deltaV | SpeedValue |

**Body:** `(v_inf ^ 2 + 2 * mu_Moon / r_periapsis) ^ (1 / 2) - (mu_Moon / r_periapsis) ^ (1 / 2)`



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

**Body:** `r_d + mfg + ops + personnel`



### <a id="calculateReliability"></a>calculateReliability

Calculates the reliability of a component over time using the exponential failure distribution.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | failureRate | FrequencyValue |
| **in** | missionTime | DurationValue |
| **out** | reliability | RatioValue |

**Body:** `exp(-(failureRate * missionTime)) as RatioValue`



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

**Body:** `crewSafe and landed and samplesReturned and instrumentsDeployed`



### <a id="calculateMassBudgetStep"></a>calculateMassBudgetStep

Calculates the remaining mass of a vehicle after a mission event.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | initialMass | MassValue |
| **in** | propellantUsed | MassValue |
| **in** | jettisonedMass | MassValue |
| **out** | finalMass | MassValue |

**Body:** `initialMass - propellantUsed - jettisonedMass`



### <a id="calculatePowerMargin"></a>calculatePowerMargin

Calculates the difference between available power and the sum of all electrical loads.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | sourcePower | PowerValue |
| **in** | totalLoadPower | PowerValue |
| **out** | powerMargin | PowerValue |

**Body:** `sourcePower - totalLoadPower`



### <a id="calculateDeltaV"></a>calculateDeltaV

Calculates the maximum change in velocity a stage can provide using the Tsiolkovsky Rocket Equation.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | isp | SpecificImpulseValue |
| **in** | m0 | MassValue |
| **in** | mf | MassValue |
| **out** | deltaV | SpeedValue |

**Body:** `isp * g0 * ln(m0 / mf)`



### <a id="calculateLaunchStageDeltaV"></a>calculateLaunchStageDeltaV

Calculates the delta-v of one burn of a launch stage (like S-IC, S-II or S-IVB). The stage carries an upper stack. The stage has the given propellant at ignition and burns the given propellant mass. The caller gives the effective specific impulse for the burn (the vacuum value for a burn in space, a mean value for a burn from the atmosphere into space).

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | stage | RocketStage |
| **in** | payloadStack | HardwareComponent |
| **in** | propellantAtIgnition | MassValue |
| **in** | propellantBurned | MassValue |
| **in** | isp | SpecificImpulseValue |
| **out** | deltaV | SpeedValue |

**Body:** `calculateDeltaV(isp, initialMass, finalMass)`



### <a id="calculateSpacecraftBurnDeltaV"></a>calculateSpacecraftBurnDeltaV

Calculates the delta-v of one burn of a self-propelled spacecraft (CSM or LM stage). The burn uses all propellant of the spacecraft. The payload stack is every part that the spacecraft carries during the burn.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | spacecraft | PropelledSpacecraft |
| **in** | payloadStack | HardwareComponent |
| **out** | deltaV | SpeedValue |

**Body:** `calculateDeltaV(isp, initialMass, finalMass)`



### <a id="sumGrossMass"></a>sumGrossMass

A utility to sum the gross (fully fueled) mass of a set of components.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | components | HardwareComponent |
| **out** | totalMass | MassValue |

**Body:** `sum(components.totalMass)`



### <a id="sumDryMass"></a>sumDryMass

A utility to sum the dry mass of a set of components.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | components | FuelledComponent |
| **out** | totalMass | MassValue |

**Body:** `sum(components.dryMass)`



### <a id="SumPowerGenerated"></a>SumPowerGenerated

Sums the generated power of the power providers of one power domain. The caller names the parts of the domain. A part of another domain does not count.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | providers | PowerProvider |
| **out** | total | PowerValue |

**Body:** `sum(providers.powerGenerated)`



### <a id="SumPowerLoad"></a>SumPowerLoad

Sums the electrical load of the power consumers of one power domain. The caller names the parts of the domain. A part of another domain does not count.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | consumers | PowerConsumer |
| **out** | total | PowerValue |

**Body:** `sum(consumers.powerLoad)`



### <a id="CalculatePhaseEnergy"></a>CalculatePhaseEnergy

Calculates the energy that a constant power gives or takes in one mission phase.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | phasePower | PowerValue |
| **in** | phaseDuration | DurationValue |
| **out** | phaseEnergy | EnergyValue |

**Body:** `phasePower * phaseDuration`



### <a id="CalculateBatteryEnergy"></a>CalculateBatteryEnergy

Calculates the stored energy of identical batteries from the nominal voltage and the capacity of one battery.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | nominalVoltage | ElectricPotentialDifferenceValue |
| **in** | capacityEach | ElectricChargeValue |
| **in** | batteryCount | Integer |
| **out** | storedEnergy | EnergyValue |

**Body:** `batteryCount * nominalVoltage * capacityEach`



### <a id="CalculateRelativeDeviation"></a>CalculateRelativeDeviation

Calculates the deviation of a model mass from a reference mass, as a ratio of the reference mass. A negative value means that the model mass is less than the reference mass.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | modelMass | MassValue |
| **in** | referenceMass | MassValue |
| **out** | deviation | RatioValue |

**Body:** `(modelMass - referenceMass) / referenceMass`



### <a id="IsWithinTolerance"></a>IsWithinTolerance

Checks that the size of a relative deviation is not more than the tolerance.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | deviation | RatioValue |
| **in** | tolerance | RatioValue |
| **out** | withinTolerance | Boolean |

**Body:** `abs(deviation) <= tolerance`



### <a id="CalculateCommunicationAvailability"></a>CalculateCommunicationAvailability

Calculates the share of the mission duration with an open communication link. The blackout duration is the sum of the unplanned blackouts.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | missionDuration | DurationValue |
| **in** | blackoutDuration | DurationValue |
| **out** | availability | RatioValue |

**Body:** `1 - blackoutDuration / missionDuration`



### <a id="CombineIndependentErrors"></a>CombineIndependentErrors

Combines three independent position errors with the root sum square.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | firstError | LengthValue |
| **in** | secondError | LengthValue |
| **in** | thirdError | LengthValue |
| **out** | combinedError | LengthValue |

**Body:** `(firstError ^ 2 + secondError ^ 2 + thirdError ^ 2) ^ (1 / 2)`



### <a id="ClockMatches"></a>ClockMatches

Checks that an observed clock value is within the tolerance of an expected clock value.

**Parameters:**

| Direction | Name | Type |
|-----------|------|------|
| **in** | observedClock | DurationValue |
| **in** | expectedClock | DurationValue |
| **in** | clockTolerance | DurationValue |
| **out** | matches | Boolean |

**Body:** `observedClock >= expectedClock - clockTolerance and observedClock <= expectedClock + clockTolerance`




## 5. Key Engineering Margins

The delta-V budget analysis verifies that the propulsive capability of each mission stage exceeds the required delta-V for each manoeuvre. All margins must be positive for the mission to be feasible.

| Manoeuvre | Required (m/s) | Stage |
|-----------|---------------|-------|
| Earth ascent to LEO | 9 400 | S-IC + S-II |
| Trans-Lunar Injection | ~3 140 (Hohmann) | S-IVB |
| Lunar Orbit Insertion + TEI | ~2 000 | Service Module SPS |
| Powered descent | 2 100 | LM Descent Stage |
| Lunar ascent | 1 870 | LM Ascent Stage |

> *The SysML v2 model evaluates the margin computations (Tsiolkovsky rocket equation applied to each stage) parametrically. For the computed margins and verification status, see `AnalysisPackage::Apollo11MissionDeltaVBudgetAnalysis`.*


## 6. Verification Constraints

The analysis cases evaluate these assert constraints. All constraints must hold for the mission model to be internally consistent.

| Analysis | Constraint |
|----------|-----------|
| SystemPowerAnalysis | `powerMargin > 0 W` |
| Apollo11MissionSuccessAnalysis | `overallMissionSuccess = true` |
| Apollo11MissionDeltaVBudgetAnalysis | `ascentMargin > 0 m/s` AND `tliMargin > 0 m/s` AND `loiMargin > 0 m/s` AND `landingMargin > 0 m/s` AND `ascentMargin_lunar > 0 m/s` |
