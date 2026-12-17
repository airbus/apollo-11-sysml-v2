//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package SoftwareBehaviorPackage {

	doc /* State behavior of the flight software of the Apollo Guidance Computer. The package has two state machines: the lunar descent programs of Luminary 099 (P63 to P68) and the response of the software to the executive overflow alarms 1201 and 1202.

		The package adds behavior to the software definitions of TechnicalSoftwarePackage. It does not change them. Each behavior definition specializes a software definition and owns its state machine (an exhibit state). The state machines are inline: they have no nested state definition.

		The package has these limits:
		- The state machines show the order of the programs and of the alarm response. They do not model code and they do not model the guidance equations.
		- Each event is an item type. It stands for a discrete event (a keyboard entry, a switch, an internal criterion of the software). The machines have no ports.
		- A transition has an after delay only when a source gives the time. The sources give no time for the events of the descent programs and of the alarms. The transitions of the two machines therefore have no delay, and the documentation of each state says "time not modelled".
		- The model has no P65 state. The source has the program P65 between P64 and the programs P66 and P67.

		Sources: LGS = Luminary099/LUNAR_LANDING_GUIDANCE_EQUATIONS.agc, TLL = Luminary099/THE_LUNAR_LANDING.agc, EXE = Luminary099/EXECUTIVE.agc, ALM = Luminary099/ALARM_AND_ABORT.agc, FSR = Luminary099/FRESH_START_AND_RESTART.agc, AOI = Luminary099/ASSEMBLY_AND_OPERATION_INFORMATION.agc, ERA = Luminary099/ERASABLE_ASSIGNMENTS.agc. All files are in the Apollo 11 source code repository. The numbers after a file name are line numbers. The snapshots of Execution/Apollo11MissionExecutionPackage.sysml give the mission times of the powered descent initiation and of the landing. */

	private import TechnicalSoftwarePackage::*;
	private import Views::*;
	private import TechnicalPortsPackage::*;


	item def SelectP63Command :> CommandSignal {
		doc /* The operator selects the program P63 on the keyboard (verb 37). Source: PINBALL_GAME_BUTTONS_AND_LIGHTS.agc lines 123-125 (verb 37, change of program), FSR 1048-1071 (the table of the programs that the keyboard can start: P63LM at line 1071). */
	}

	item def SelectP68Command :> CommandSignal {
		doc /* The operator selects the program P68 on the keyboard (verb 37). Source: FSR 1048-1071 (the table of the programs that the keyboard can start: LANDJUNK, the program P68, at line 1070 and DESASCNT at line 1161). */
	}

	item def GuidancePhaseSwitch :> CommandSignal {
		doc /* The landing guidance moves to the next guidance phase (from BRAKQUAD to APPRQUAD). The criterion is the pad-loaded value TENDBRAK, which the guidance compares with the time to go. Source: LGS 692-709 (EXTLOGIC, label EXSPOT1), ERA 2096-2099 (TENDBRAK and DELTTFAP: "increment added to TTF/8 when switching from P63 to P64"). */
	}

	item def ManualThrottleSelected :> CommandSignal {
		doc /* The manual throttle discrete appears. The monitor of the auto modes (R13) then selects P67. Source: LGS 130-139 and 187-192. */
	}

	item def ManualThrottleReleased :> CommandSignal {
		doc /* The manual throttle discrete disappears while P67 runs. The monitor of the auto modes (R13) then selects P66. Source: LGS 130-131 and 140-145. */
	}

	item def RateOfDescentSwitchClicked :> CommandSignal {
		doc /* The crew clicks the rate-of-descent switch (the counter RODCOUNT is not zero) while the attitude-hold discrete is present. The monitor of the auto modes (R13) then selects P66. Source: LGS 194-208 (the comment at line 205: "HAS THE ROD SWITCH BEEN CLICKED?"; at line 208: "YES. SWITCH INTO THE ROD MODE."). */
	}

	item def ExecutiveNoVacAreaCondition :> CommandSignal {
		doc /* The executive has no free VAC area for a new job. Source: EXE 133-147 (FINDVAC2 tests VAC1USE to VAC5USE). */
	}

	item def ExecutiveNoCoreSetCondition :> CommandSignal {
		doc /* The executive has no free core set for a new job. Source: EXE 155-208 (NOVAC2 and NEXTCORE test the 7 core sets, NO.CORES at line 162). */
	}

	item def SoftwareRestartEvent :> CommandSignal {
		doc /* A software restart of the flight software. Source: FSR 203-206 (GOPROG), FSR 281-283 (ENEMA), ALM 133-149 (BAILOUT and WHIMPER). */
	}


	part def LunarDescentProgramBehavior :> LunarDescentPrograms {
		doc /* The lunar descent programs of Luminary 099 with the state machine of their order. The attribute majorMode holds the number of the program that runs (0 for P00, the idle program: FSR 689-692). The machine assigns it at each state entry. The numbers come from the DEC entries after the calls of NEWMODEX (LGS 144-145, 187-188 and 260-261) and from the program table of FSR 1070-1071. */
		attribute majorMode : ScalarValues::Integer = 0;

		exhibit state descentProgram {
			doc /* The order of the lunar descent programs: P63 (braking), P64 (approach), P66 (rate of descent) or P67 (manual), and P68 (landing confirmation). The guidance phases BRAKQUAD, APPRQUAD and VERTICAL are in LGS 40-44. The Execution package gives the mission time of the powered descent initiation (snapshot atPDI, 369185.2 s) and of the landing (snapshot atLanding, 369939.9 s). The difference is 754.7 s. The sources give no time for the single programs, so the transitions have no after delay. */

			state Idle {
				doc /* No landing program runs. The major mode is P00. Source: FSR 689-692. The keyboard starts P63 (FSR 1048-1071). Time not modelled: the Execution package gives the time of the powered descent initiation (atPDI) but no source gives the time of the keyboard entry. */
			}
			state P63Braking {
				doc /* P63, the braking phase of the lunar landing. It runs the ignition algorithm (IGNALG) and then the guidance phase BRAKQUAD. Source: TLL 35-38 (title of P63), TLL 77-92 (IGNALG), LGS 42 (WCHPHASE = 0 is BRAKQUAD). Time not modelled. */
				entry action enterP63 { assign majorMode := 63; }
			}
			state P64Approach {
				doc /* P64, the approach phase. The guidance phase is APPRQUAD. The crew can redesignate the landing site: the display of P64 permits redesignations. Source: LGS 43 (WCHPHASE = 1 is APPRQUAD), LGS 260-261 (STARTP64 with DEC 64), LGS 856-881 (P64DISPS and P64CEED: "ENABLE REDESIGNATION LOGIC"). The source has a program P65 (LGS 252-258) between this state and the states P66RateOfDescent and P67Manual. The model does not have it. Time not modelled. */
				entry action enterP64 { assign majorMode := 64; }
			}
			state P66RateOfDescent {
				doc /* P66, the rate-of-descent mode (ROD). On entry, the program sets the desired altitude rate equal to the current altitude rate. Then the rate-of-descent task updates the desired altitude rate (RODCOMP). The guidance phase is VERTICAL. Source: LGS 143-148 (STARTP66), LGS 44 and 176 (VERTICAL), LGS 934-953 (RODTASK and RODCOMP). Time not modelled. */
				entry action enterP66 { assign majorMode := 66; }
			}
			state P67Manual {
				doc /* P67, the manual mode. The monitor of the auto modes selects it when the manual throttle discrete appears. The source comment at the entry of the vertical guidance for P67 reads "TERMINATE GROUP 3". The guidance phase is VERTICAL. Source: LGS 130-139 (R13), LGS 187-192 (STARTP67 with DEC 67), LGS 922-923 (P67VERT). Time not modelled. */
				entry action enterP67 { assign majorMode := 67; }
			}
			state Landed {
				doc /* P68, the landing confirmation. The program zeroes the attitude error, sets the 5 degree deadband, sets the surface flag and computes the landing site. It then shows the noun 43 (V06N43) and asks the operator to select P57. Source: TLL 277-334 (P68, LANDJUNK, V06N43). Time not modelled: the snapshot atLanding of the Execution package (369939.9 s) is the touchdown. The operator selects P68 after the touchdown, and no source gives that time. */
				entry action enterP68 { assign majorMode := 68; }
			}

			transition first start then Idle;
			transition first Idle accept SelectP63Command then P63Braking;
			transition first P63Braking accept GuidancePhaseSwitch then P64Approach;
			transition first P64Approach accept RateOfDescentSwitchClicked then P66RateOfDescent;
			transition first P64Approach accept ManualThrottleSelected then P67Manual;
			transition first P66RateOfDescent accept ManualThrottleSelected then P67Manual;
			transition first P67Manual accept ManualThrottleReleased then P66RateOfDescent;
			transition first P66RateOfDescent accept SelectP68Command then Landed;
			transition first P67Manual accept SelectP68Command then Landed;
		}
	}


	part def ProgramAlarmBehavior :> AGCAlarmHandler {
		doc /* The alarm handler with the state machine of the response to the executive overflow alarms. The attribute alarmCode holds the code of the last alarm (0 when there is no alarm). The attribute programAlarmLight is true after an alarm: the alarm routines turn on the program alarm light for the first alarm (ALM 66-69 and 85-87). The sources of the Luminary 099 software are in the documentation of the states. The Comanche 055 software has the same alarm calls (Comanche055/EXECUTIVE.agc lines 146 and 205). */
		attribute alarmCode : ScalarValues::Integer = 0;
		attribute programAlarmLight : ScalarValues::Boolean = false;

		exhibit state alarmResponse {
			doc /* The response of the flight software to the alarms 1201 (no VAC areas) and 1202 (no core sets). The executive raises the alarm with the routine BAILOUT1. The alarm routines store the code and turn on the program alarm light. A software restart follows. After the restart the software starts again the programs that ran. The alarm table marks both codes with * ("an abort code that results in a software restart"). Source: EXE 133-147 and 155-208, ALM 189-196 and 66-69, AOI 966-967 and 1014, FSR 203-206. No source gives a time for the alarm or for the restart, so the transitions have no after delay. */

			state Normal {
				doc /* The executive finds a free VAC area and a free core set for each new job. No alarm is active. Source: EXE 133-143 (VACFOUND) and 155-165 (CORFOUND). Time not modelled. */
			}
			state Alarm1201 {
				doc /* Executive overflow: no VAC area. The routine FINDVAC2 finds none of the five VAC areas free and calls BAILOUT1 with the code 1201. Source: EXE 133-147 (OCT 1201 at line 147), AOI 966 ("EXECUTIVE OVERFLOW - NO VAC AREAS"). Time not modelled. */
				entry action raiseAlarm1201 { assign alarmCode := 1201; assign programAlarmLight := true; }
			}
			state Alarm1202 {
				doc /* Executive overflow: no core set. The executive finds none of the seven core sets free and calls BAILOUT1 with the code 1202. Source: EXE 155-208 (OCT 1202 at line 208, NO.CORES = 7 at line 162), AOI 967 ("EXECUTIVE OVERFLOW - NO CORE SETS"). Time not modelled. */
				entry action raiseAlarm1202 { assign alarmCode := 1202; assign programAlarmLight := true; }
			}
			state Recovered {
				doc /* The software restart is complete. The restart routine GOPROG restarts the programs that ran at the time of the restart. If P66 runs, it initializes itself again and continues. The alarm code and the alarm light do not change. Source: FSR 203 (comment of GOPROG: "RESTART ANY PROGRAMS WHICH MAY HAVE BEEN RUNNING AT THE TIME"), FSR 281-283 (ENEMA), FSR 315-317 (comment on RODFLAG: "IF P66 IS IN OPERATION IT WILL RE-INITIALIZE ITSELF AND CONTINUE"). Time not modelled. */
			}

			transition first start then Normal;
			transition first Normal accept ExecutiveNoVacAreaCondition then Alarm1201;
			transition first Normal accept ExecutiveNoCoreSetCondition then Alarm1202;
			transition first Alarm1201 accept SoftwareRestartEvent then Recovered;
			transition first Alarm1202 accept SoftwareRestartEvent then Recovered;
		}
	}

	view DescentProgramStatesView {
		expose LunarDescentProgramBehavior::descentProgram::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
	view ProgramAlarmStatesView {
		expose ProgramAlarmBehavior::alarmResponse::*;
		render asInterconnectionDiagram;
		filter @SysML::StateUsage;
	}
}
