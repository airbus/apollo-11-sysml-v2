# Apollo 11 Mission: Purpose & Stakeholder Analysis


## 1. Introduction

This document defines the overarching purpose of the Apollo 11 mission, the stakeholders it served, their fundamental needs, the mission goals, and the system capabilities derived to satisfy those needs.

*Note: This document is automatically generated from the SysML v2 Apollo 11 model baseline.*


## 2. Mission Goals

The Apollo 11 mission was defined by the following formal goals:

* <a id="goToMoon"></a>**goToMoon:** Perform a crewed lunar landing and return to Earth.
* <a id="flag"></a>**flag:** Put a USA flag on the moon.
* <a id="samples"></a>**samples:** Gather samples of lunar-surface materials and bring them back to Earth.
* <a id="pictures"></a>**pictures:** Extensively photograph the lunar terrain, the deployed scientific equipment, the LM spacecraft, and each other, both with still and motion picture cameras.
* <a id="deploy"></a>**deploy:** Deployment of a television camera to transmit signals to Earth; and deployment of a solar wind composition experiment, seismic experiment package and a Laser Ranging Retroreflector.


## 3. Stakeholder Profiles

The following stakeholders had a direct or indirect interest in the Apollo 11 mission. Concerns are captured directly from the model.


#### <a id="NASA"></a>NASA

**Concerns:**

* Mission Success (technical & operational)
* Astronaut Safety
* Maintaining Public & Political Funding
* International Prestige (Cold War superiority)
* Scientific Return from Lunar Samples
* Preventing Back Contamination (Quarantine)

**Stakeholder Needs:**

* **[SHN-N001](#MissionSuccess)** — The mission shall succeed in all its technical and operational objectives.
* **[SHN-N002](#AstronautSafety)** — The mission shall ensure the safety and survival of the astronauts throughout all phases.
* **[SHN-N003](#ProgrammaticFunding)** — The mission's execution and public profile shall be managed to maintain continued public and political support and funding.
* **[SHN-N004](#InternationalPrestige)** — The mission shall demonstrate technological superiority and achieve its primary objectives before any competing nation.
* **[SHN-N005](#ScientificReturn)** — The mission shall yield significant scientific data, primarily through the return of lunar samples.
* **[SHN-N006](#PlanetaryProtection)** — The mission shall prevent the contamination of Earth's biosphere by potential extraterrestrial life forms.


#### <a id="Apollo11Crew"></a>Apollo11Crew

This stakeholder stands for the three crew members. They are the individuals commander, commandModulePilot and lunarModulePilot of Apollo11Mission.

**Concerns:**

* Personal Survival
* Successful Execution of Mission Procedures
* Managing Stress & Performance Pressure
* Adequate Training & Preparation
* Unknowns of Lunar Environment (e.g., dust, regolith stability)

**Stakeholder Needs:**

* **[SHN-N007](#CrewSurvival)** — The mission systems and procedures shall ensure the crew can survive all mission phases. N007 is the crew view of the same concern. Both needs keep their own refining capabilities.
* **[SHN-N008](#ProceduralSuccess)** — The mission shall provide the tools, training, and systems necessary for the successful execution of all assigned procedures.
* **[SHN-N009](#PerformanceUnderPressure)** — The mission environment and crew selection shall enable the management of extreme stress and pressure to ensure peak performance.
* **[SHN-N010](#TrainingFidelity)** — The mission training program shall adequately prepare the crew for all nominal and contingency scenarios.
* **[SHN-N011](#EnvironmentalHazardProtection)** — The mission systems shall protect the crew from the known and unknown hazards of the lunar environment.


#### <a id="MissionControlTeam"></a>MissionControlTeam

**Concerns:**

* Real-time Problem Solving (e.g., 1202/1201 alarms)
* Accurate Data Analysis & Decision Making
* Continuous Crew Support & Communication
* Operational Flawlessness & Coordination

**Stakeholder Needs:**

* **[SHN-N012](#RealtimeProblemSolving)** — The mission systems shall provide the necessary data and communication links to enable real-time problem solving from the ground.
* **[SHN-N013](#DataAccuracy)** — The mission shall provide accurate and reliable telemetry to support critical ground-based decision making.
* **[SHN-N014](#ContinuousSupport)** — The mission shall enable continuous communication to provide uninterrupted support to the flight crew.
* **[SHN-N015](#OperationalCoordination)** — The mission shall be executed with a high degree of coordination between all flight and ground control teams.


#### <a id="Grumman"></a>Grumman

**Concerns:**

* Successful Lunar Module Performance
* Meeting Schedule & Budget
* Company Reputation

**Stakeholder Needs:**

* **[SHN-N016](#LunarModulePerformance)** — The Lunar Module vehicle shall perform all its functions successfully, including landing, life support, and ascent.
* **[SHN-N017](#ProgrammaticAdherence)** — The development and delivery of the Lunar Module shall adhere to the programmatic schedule and budget.
* **[SHN-N018](#ReputationalSuccess)** — The success of the Lunar Module shall enhance the company's reputation as a leading aerospace contractor.


#### <a id="USGovernment"></a>USGovernment

**Concerns:**

* National Prestige (Space Race victory)
* Public Confidence & Morale
* Justifying Financial Investment
* National Security

**Stakeholder Needs:**

* **[SHN-N019](#NationalPrestige)** — The mission shall achieve its goal of a crewed lunar landing to demonstrate national technological supremacy. N019 is the government view of the same concern. Both needs keep their own refining capabilities.
* **[SHN-N020](#PublicConfidence)** — The mission shall be conducted successfully and safely to bolster public confidence and morale.
* **[SHN-N021](#InvestmentJustification)** — The mission shall produce sufficient scientific and symbolic returns to justify the significant national financial investment.
* **[SHN-N022](#NationalSecurityDemonstration)** — The mission shall demonstrate advanced technological capabilities relevant to national security.


#### <a id="SovietUnion"></a>SovietUnion

**Concerns:**

* Loss of Prestige (being beaten to the Moon)
* Assessing US Technological Capabilities



#### <a id="Geologists"></a>Geologists

**Concerns:**

* Valuable Lunar Sample Collection
* Deployment of Scientific Instruments (e.g., seismometer)
* Integrity & Non-contamination of Samples
* Access to Data & Samples



#### <a id="AmericanPublic"></a>AmericanPublic

**Concerns:**

* National Pride & Inspiration
* Astronaut Safety
* Cost vs. Other Priorities (minority view)



#### <a id="GlobalPublic"></a>GlobalPublic

**Concerns:**

* Shared Human Achievement
* Peaceful Use of Space



#### <a id="NewsMedia"></a>NewsMedia

**Concerns:**

* Accurate & Timely Reporting
* Access to Information & Officials
* Compelling Narrative



#### <a id="AstronautFamilies"></a>AstronautFamilies

**Concerns:**

* Safety of Loved Ones
* Privacy from Public Scrutiny



#### <a id="FutureGenerations"></a>FutureGenerations

**Concerns:**

* Legacy of Exploration
* Preservation of Knowledge




## 4. Stakeholder Needs

The following stakeholder needs were formally captured to drive the mission's capability and requirement derivation. Each need is owned by the stakeholder whose interest it represents.

| ID | Name | Description | Rationale |
|----|------|-------------|-----------|
| <a id="MissionSuccess"></a>SHN-N001 | MissionSuccess | The mission shall succeed in all its technical and operational objectives. | The primary responsibility of the agency is to successfully execute the missions it is tasked with, thereby fulfilling its national mandate. |
| <a id="AstronautSafety"></a>SHN-N002 | AstronautSafety | The mission shall ensure the safety and survival of the astronauts throughout all phases. | The agency has a fundamental duty of care for its personnel, and the success of the human spaceflight program depends on ensuring crew safety. |
| <a id="ProgrammaticFunding"></a>SHN-N003 | ProgrammaticFunding | The mission's execution and public profile shall be managed to maintain continued public and political support and funding. | The Apollo program's existence is contingent on a massive financial commitment, which requires sustained political and public approval. |
| <a id="InternationalPrestige"></a>SHN-N004 | InternationalPrestige | The mission shall demonstrate technological superiority and achieve its primary objectives before any competing nation. | A core driver of the Apollo program was to win the Space Race, a key element of the Cold War geopolitical landscape. |
| <a id="ScientificReturn"></a>SHN-N005 | ScientificReturn | The mission shall yield significant scientific data, primarily through the return of lunar samples. | Beyond the political goals, a key justification for the mission is the unique opportunity for scientific discovery. |
| <a id="PlanetaryProtection"></a>SHN-N006 | PlanetaryProtection | The mission shall prevent the contamination of Earth's biosphere by potential extraterrestrial life forms. | As a matter of public safety and scientific integrity, the agency must ensure that no harm comes from introducing unsterilized materials to Earth. |
| <a id="CrewSurvival"></a>SHN-N007 | CrewSurvival | The mission systems and procedures shall ensure the crew can survive all mission phases. N007 is the crew view of the same concern. Both needs keep their own refining capabilities. | The most fundamental need of any human participant in a high-risk endeavor is to survive the experience. |
| <a id="ProceduralSuccess"></a>SHN-N008 | ProceduralSuccess | The mission shall provide the tools, training, and systems necessary for the successful execution of all assigned procedures. | The crew's professional responsibility and the mission's success depend on their ability to perform their tasks correctly. |
| <a id="PerformanceUnderPressure"></a>SHN-N009 | PerformanceUnderPressure | The mission environment and crew selection shall enable the management of extreme stress and pressure to ensure peak performance. | The psychological demands of a lunar mission are extreme; the crew's ability to cope is critical to success and safety. |
| <a id="TrainingFidelity"></a>SHN-N010 | TrainingFidelity | The mission training program shall adequately prepare the crew for all nominal and contingency scenarios. | High-fidelity training is the primary tool for mitigating risks and ensuring the crew can respond correctly to any situation. |
| <a id="EnvironmentalHazardProtection"></a>SHN-N011 | EnvironmentalHazardProtection | The mission systems shall protect the crew from the known and unknown hazards of the lunar environment. | Hazards such as abrasive dust and unstable ground pose a direct threat to the crew and equipment on the lunar surface. |
| <a id="RealtimeProblemSolving"></a>SHN-N012 | RealtimeProblemSolving | The mission systems shall provide the necessary data and communication links to enable real-time problem solving from the ground. | Unforeseen anomalies are expected, and Mission Control's ability to analyze and solve them in real-time is a critical safety function. |
| <a id="DataAccuracy"></a>SHN-N013 | DataAccuracy | The mission shall provide accurate and reliable telemetry to support critical ground-based decision making. | The safety of the crew and success of the mission depend on ground controllers making decisions based on correct data. |
| <a id="ContinuousSupport"></a>SHN-N014 | ContinuousSupport | The mission shall enable continuous communication to provide uninterrupted support to the flight crew. | The crew in space relies on the ground team for information, calculations, and support that they cannot manage alone. |
| <a id="OperationalCoordination"></a>SHN-N015 | OperationalCoordination | The mission shall be executed with a high degree of coordination between all flight and ground control teams. | A complex mission requires flawless teamwork and communication across multiple specialized teams to function correctly. |
| <a id="LunarModulePerformance"></a>SHN-N016 | LunarModulePerformance | The Lunar Module vehicle shall perform all its functions successfully, including landing, life support, and ascent. | As the manufacturer, the company's primary interest is the successful and reliable performance of its product. |
| <a id="ProgrammaticAdherence"></a>SHN-N017 | ProgrammaticAdherence | The development and delivery of the Lunar Module shall adhere to the programmatic schedule and budget. | Meeting contractual obligations regarding schedule and budget is a primary business need for any contractor. |
| <a id="ReputationalSuccess"></a>SHN-N018 | ReputationalSuccess | The success of the Lunar Module shall enhance the company's reputation as a leading aerospace contractor. | A successful high-profile mission provides immense reputational value and secures opportunities for future contracts. |
| <a id="NationalPrestige"></a>SHN-N019 | NationalPrestige | The mission shall achieve its goal of a crewed lunar landing to demonstrate national technological supremacy. N019 is the government view of the same concern. Both needs keep their own refining capabilities. | The mission was a central element of the Cold War Space Race, and achieving the landing was a primary geopolitical objective. |
| <a id="PublicConfidence"></a>SHN-N020 | PublicConfidence | The mission shall be conducted successfully and safely to bolster public confidence and morale. | A successful mission serves as a unifying national event and a demonstration of the government's capabilities. |
| <a id="InvestmentJustification"></a>SHN-N021 | InvestmentJustification | The mission shall produce sufficient scientific and symbolic returns to justify the significant national financial investment. | The high cost of the program necessitates tangible results, such as scientific knowledge and national prestige, to be considered a worthwhile expenditure. |
| <a id="NationalSecurityDemonstration"></a>SHN-N022 | NationalSecurityDemonstration | The mission shall demonstrate advanced technological capabilities relevant to national security. | The capabilities required for a lunar mission (e.g., large rockets, global tracking, precision guidance) are inherently linked to national security interests. |


## 5. System Capabilities

The following system capabilities were defined to address the stakeholder needs. Each capability is derived from one or more stakeholder needs and contributes to achieving the mission goals.

| Name | Description | Derived from Stakeholder Needs |
|------|-------------|-------------------------------|
| <a id="ProgrammaticAndPublicAffairsManagement"></a>**ProgrammaticAndPublicAffairsManagement** | The ability to manage budgets, schedules, stakeholder communications, and public relations to maintain political and public support for a large-scale, high-cost program. | [SHN-N003](#ProgrammaticFunding), [SHN-N017](#ProgrammaticAdherence), [SHN-N018](#ReputationalSuccess), [SHN-N020](#PublicConfidence) |
| <a id="HeavyLiftLaunch"></a>**HeavyLiftLaunch** | The capability to propel extremely heavy payloads from Earth's surface into various orbital and interplanetary trajectories. | [SHN-N001](#MissionSuccess), [SHN-N019](#NationalPrestige), [SHN-N022](#NationalSecurityDemonstration) |
| <a id="MultiStagePropulsion"></a>**MultiStagePropulsion** | The ability to efficiently shed mass during ascent through the sequential operation of multiple rocket stages, optimizing for different phases of flight. | [SHN-N001](#MissionSuccess) |
| <a id="PrecisionOrbitalMechanics"></a>**PrecisionOrbitalMechanics** | The capability to accurately calculate, execute, and refine trajectories and orbital maneuvers in complex gravitational fields (Earth-Moon system). This includes achieving and maintaining stable orbits, as well as performing precise rendezvous and docking operations in space. | [SHN-N001](#MissionSuccess), [SHN-N022](#NationalSecurityDemonstration) |
| <a id="AtmosphericReentryAndLanding"></a>**AtmosphericReentryAndLanding** | The ability to guide a spacecraft safely through Earth's atmosphere, dissipate extreme heat, control descent, and achieve a soft water landing. | [SHN-N002](#AstronautSafety), [SHN-N007](#CrewSurvival) |
| <a id="DeepSpaceHabitationAndLifeSupport"></a>**DeepSpaceHabitationAndLifeSupport** | Providing sustained environments for humans in the vacuum of space, managing air quality, temperature, humidity, water, and waste for extended durations. | [SHN-N002](#AstronautSafety), [SHN-N007](#CrewSurvival), [SHN-N011](#EnvironmentalHazardProtection), [SHN-N016](#LunarModulePerformance) |
| <a id="AutonomousAndAssistedNavigationGuidanceAndControl"></a>**AutonomousAndAssistedNavigationGuidanceAndControl** | Systems capable of determining position and velocity, calculating optimal paths, and executing maneuvers, both independently and with ground assistance. | [SHN-N022](#NationalSecurityDemonstration) |
| <a id="InSpacePropulsion"></a>**InSpacePropulsion** | The ability to provide thrust for major orbital changes and trans-planetary injections using highly reliable and powerful engines. | [SHN-N001](#MissionSuccess) |
| <a id="PowerGenerationAndDistribution"></a>**PowerGenerationAndDistribution** | Reliable systems to generate and distribute electrical power to all spacecraft systems throughout the mission. | [SHN-N001](#MissionSuccess) |
| <a id="LunarSurfaceLandingAndAscent"></a>**LunarSurfaceLandingAndAscent** | The specialized capability to de-orbit, perform a powered descent to a planetary surface, and then launch from that surface back into orbit. | [SHN-N004](#InternationalPrestige), [SHN-N016](#LunarModulePerformance), [SHN-N019](#NationalPrestige) |
| <a id="GlobalTrackingAndCommunication"></a>**GlobalTrackingAndCommunication** | Maintaining continuous contact and data exchange with spacecraft across vast distances using a worldwide network of ground stations. | [SHN-N014](#ContinuousSupport) |
| <a id="RealtimeMissionControl"></a>**RealtimeMissionControl** | The ability to monitor thousands of operational parameters, analyze data, and make critical, time-sensitive decisions to guide and support the mission. | [SHN-N012](#RealtimeProblemSolving), [SHN-N013](#DataAccuracy), [SHN-N014](#ContinuousSupport), [SHN-N015](#OperationalCoordination) |
| <a id="ContingencyPlanningAndRapidResponse"></a>**ContingencyPlanningAndRapidResponse** | Developing and implementing procedures to address unforeseen anomalies or failures swiftly and effectively. | [SHN-N002](#AstronautSafety), [SHN-N007](#CrewSurvival) |
| <a id="CrewTrainingAndSimulation"></a>**CrewTrainingAndSimulation** | Rigorous programs to prepare astronauts for all mission aspects, including emergency procedures, through realistic simulations and drills. | [SHN-N008](#ProceduralSuccess), [SHN-N010](#TrainingFidelity), [SHN-N015](#OperationalCoordination) |
| <a id="HumanPerformanceUnderExtremeStress"></a>**HumanPerformanceUnderExtremeStress** | The ability of individuals and teams to maintain focus, make sound judgments, and execute complex tasks during high-stakes situations with immense pressure. | [SHN-N009](#PerformanceUnderPressure) |
| <a id="ComplexSoftwareDevelopment"></a>**ComplexSoftwareDevelopment** | Creating and verifying intricate software for real-time control, navigation, and system management in highly constrained environments. | [SHN-N001](#MissionSuccess) |
| <a id="ComplexLogisticsAndIntegration"></a>**ComplexLogisticsAndIntegration** | The capacity to manage the design, manufacturing, assembly, and testing of highly complex, interdependent systems on an unprecedented scale. | [SHN-N001](#MissionSuccess) |
| <a id="LaunchOperationsManagement"></a>**LaunchOperationsManagement** | The specialized ability to meticulously prepare, fuel, and execute the launch of large-scale rockets with precision and safety. | [SHN-N001](#MissionSuccess) |
| <a id="AdaptabilityAndProblemSolving"></a>**AdaptabilityAndProblemSolving** | The inherent human capacity to adjust to unexpected challenges and devise creative solutions in real-time. | [SHN-N012](#RealtimeProblemSolving) |
| <a id="ExtravehicularActivitySupport"></a>**ExtravehicularActivitySupport** | Providing specialized protective suits and equipment that allow humans to operate and perform tasks safely and effectively in the vacuum and harsh environments of space and planetary surfaces. | [SHN-N011](#EnvironmentalHazardProtection) |
| <a id="LunarMobility"></a>**LunarMobility** | The ability for astronauts to move and work efficiently in lunar gravity. | [SHN-N005](#ScientificReturn) |
| <a id="ScientificDataAcquisitionAndSampleReturn"></a>**ScientificDataAcquisitionAndSampleReturn** | The capability to deploy scientific instruments, collect geological samples from an extraterrestrial body, and return them safely for Earth-based analysis. | [SHN-N005](#ScientificReturn), [SHN-N021](#InvestmentJustification) |
| <a id="PlanetaryProtectionPractice"></a>**PlanetaryProtectionPractice** | Implementing stringent protocols to prevent the biological contamination of Earth from returned extraterrestrial samples and to minimize contamination of the extraterrestrial body. | [SHN-N006](#PlanetaryProtection) |
| <a id="RobustCommunicationAndTelemetry"></a>**RobustCommunicationAndTelemetry** | Establishing and maintaining reliable data and voice links over vast distances, including transmitting live video. | [SHN-N013](#DataAccuracy) |
| <a id="ToolDevelopment"></a>**ToolDevelopment** | Creating specialized tools for lunar surface tasks (e.g., sample collection, instrument deployment). | [SHN-N008](#ProceduralSuccess) |
