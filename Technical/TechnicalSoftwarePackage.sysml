//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package TechnicalSoftwarePackage {

	doc /* The flight software of the technical layer. The package holds two groups of definitions.

		The first group is the flight software of the two Apollo Guidance Computers of Apollo 11: Comanche 055 (Colossus 2A) in the Command Module and Luminary 099 (Luminary 1A) in the Lunar Module. The data come from the Apollo 11 source code repository (the directories Comanche055 and Luminary099) and from the octal listings of the Virtual AGC project (Comanche055.binsource and Luminary099.binsource). A count is a count of the source files or of the listing, as the documentation of each value says. The model shows the structure of the software with a few modules. It is not a complete module list and it does not model code.

		The second group is the flight program of the Launch Vehicle Digital Computer (LVDC). The source code of this program is lost. The modules come from the Virtual AGC page on the LVDC. That page names the modules of the later programs, not the program of Apollo 11. Every element of this group is an assumption, and its documentation says so. The group has no size, count or other number. */

	private import CoSMAPackage::*;
	private import Views::*;

	part def AGCFlightSoftware :> SoftwareComponent {
		doc /* The flight software of an Apollo Guidance Computer (AGC). The computer is the hardware (ApolloGuidanceComputer in TechnicalComponentsPackage). The software runs on it. Each computer carries one program: Comanche 055 in the Command Module and Luminary 099 in the Lunar Module. */
		attribute programName : ScalarValues::String {
			doc /* The name of the program. */
		}
		attribute revision : ScalarValues::String {
			doc /* The revision of the assembly, as the notation on the hardcopy of the source code gives it. */
		}
		attribute assemblyDate : ScalarValues::String {
			doc /* The date and the time of day of the assembly, as the notation on the hardcopy gives them (year-month-day hour:minute). The notation does not give the time zone. */
		}
		attribute sourceFileCount : ScalarValues::Integer {
			doc /* The number of source files (files with the extension .agc) in the directory of the program in the source code repository. The count includes the file MAIN.agc. */
		}
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of all the source files of the program. The count includes comment lines and blank lines. */
		}
		attribute fixedMemoryWordsUsed : ScalarValues::Integer {
			doc /* The number of words of the fixed memory that hold an octal value in the octal listing of the program. The listing has 36 banks of 1024 words. It marks the words that the program does not use with the character @. The count does not include the marked words. The fixed memory of the computer has 36864 words (ApolloGuidanceComputer.fixedMemoryWords). */
		}
	}


	part def AGCExecutive :> SoftwareComponent {
		doc /* The executive of the AGC flight software. It starts the jobs (programs with a priority) and gives a job a work area in the erasable memory (a VAC area or a core set). When no work area is free, it raises the program alarm 1201 (no VAC area) or 1202 (no core set). Source: EXECUTIVE.agc (OCT 1201 at line 147 and OCT 1202 at line 208 in Luminary099). */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the source file. The count includes comment lines and blank lines. */
		}
	}

	part def AGCWaitlist :> SoftwareComponent {
		doc /* The waitlist of the AGC flight software. It calls a task (a short program) after a delay, which the caller gives in centiseconds. Source: WAITLIST.agc (the description of the program in the file header). */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the source file. The count includes comment lines and blank lines. */
		}
	}

	part def AGCInterpreter :> SoftwareComponent {
		doc /* The interpreter of the AGC flight software. It runs the interpretive programs: programs that are written in interpretive instructions (for example DLOAD) in place of machine instructions. Source: INTERPRETER.agc (section 1 of the file is the dispatcher). */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the source file. The count includes comment lines and blank lines. */
		}
	}

	part def AGCRestartControl :> SoftwareComponent {
		doc /* The fresh start and the restart of the AGC flight software. A fresh start initializes the computer. The display program requests it. A restart starts again the programs that ran when the restart happened. Source: FRESH_START_AND_RESTART.agc (the comment before the label GOPROG). */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the source file. The count includes comment lines and blank lines. */
		}
	}

	part def AGCAlarmHandler :> SoftwareComponent {
		doc /* The alarm and abort routines of the AGC flight software. The routine ALARM turns on the program alarm light and stores the alarm code, but it does not display the code. The routine PRIOLARM displays the alarm code through the display V05N09. The executive calls the routine BAILOUT1 of this module to raise the alarms 1201 and 1202. Source: ALARM_AND_ABORT.agc and EXECUTIVE.agc (lines 145-147 and 204-208 in Luminary099). */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the source file. The count includes comment lines and blank lines. */
		}
	}

	part def AGCDisplayInterface :> SoftwareComponent {
		doc /* The keyboard and display program of the AGC flight software (the PINBALL program). It runs under the control of the executive and exchanges information between the computer and the operator through the DSKY. The operator gives a verb and a noun: the verb says what the computer must do, and the noun says what the verb acts on. Source: PINBALL_GAME_BUTTONS_AND_LIGHTS.agc (the functional description in the file header). */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the source file. The count includes comment lines and blank lines. */
		}
	}

	part def LunarDescentPrograms :> SoftwareComponent {
		doc /* The programs of the Luminary flight software for the lunar landing. THE_LUNAR_LANDING.agc has P63 (braking phase) and P68 (landing confirmation). LUNAR_LANDING_GUIDANCE_EQUATIONS.agc has the flight sequence tables and the guidance equations for the phases BRAKQUAD (P63), APPRQUAD (P64) and VERTICAL (P65, P66 and P67). It also has the monitor of the auto modes (R13) that selects P66 or P67. THROTTLE_CONTROL_ROUTINES.agc has the control of the throttle of the descent engine. */
		attribute sourceLineCount : ScalarValues::Integer {
			doc /* The number of lines of the three source files together. The count includes comment lines and blank lines. */
		}
	}


	part def Luminary099 :> AGCFlightSoftware {
		doc /* The flight software of the Lunar Module: Luminary 1A, build 099. It runs on the AGC of the Lunar Module (the LGC).
			Source: the README of the Apollo 11 source code repository and the file headers of the directory Luminary099 ("Part of the source code for Luminary 1A build 099"). The directory name Luminary099 is the build number. */
		attribute :>> programName = "Luminary 1A";
		attribute :>> revision = "001 of AGC program LMY99, number 2021112-061" {
			doc /* Source: the README of the Apollo 11 source code repository and the notation on the hardcopy in the file headers ("Assemble revision 001 of AGC program LMY99 by NASA 2021112-061"). */
		}
		attribute :>> assemblyDate = "1969-07-14 16:27" {
			doc /* Source: the README of the Apollo 11 source code repository and the notation on the hardcopy in the file headers (16:27 JULY 14, 1969). The date is the date of the assembly of the program, not the date of the flight. */
		}
		attribute :>> sourceFileCount = 90 {
			doc /* Source: the directory Luminary099 of the Apollo 11 source code repository. It has 90 files with the extension .agc, MAIN.agc included. */
		}
		attribute :>> sourceLineCount = 64838 {
			doc /* Source: the 90 files of the directory Luminary099 of the Apollo 11 source code repository. The count is the number of lines of these files, with comment lines and blank lines. */
		}
		attribute :>> fixedMemoryWordsUsed = 36640 {
			doc /* Source: the octal listing Luminary099/Luminary099.binsource of the Virtual AGC project. The count is the number of words with an octal value (five octal digits) in the 36 banks of the listing. The listing has 36864 words (36 banks of 1024 words). It marks 224 words with @ (unused words). The count does not include these 224 words: 36640 + 224 = 36864. */
		}

		part executive : AGCExecutive {
			attribute :>> sourceLineCount = 503 {
				doc /* Source: Luminary099/EXECUTIVE.agc, counted with comment lines and blank lines. */
			}
		}
		part waitlist : AGCWaitlist {
			attribute :>> sourceLineCount = 564 {
				doc /* Source: Luminary099/WAITLIST.agc, counted with comment lines and blank lines. */
			}
		}
		part interpreter : AGCInterpreter {
			attribute :>> sourceLineCount = 3075 {
				doc /* Source: Luminary099/INTERPRETER.agc, counted with comment lines and blank lines. */
			}
		}
		part restartControl : AGCRestartControl {
			attribute :>> sourceLineCount = 1242 {
				doc /* Source: Luminary099/FRESH_START_AND_RESTART.agc, counted with comment lines and blank lines. */
			}
		}
		part alarmHandler : AGCAlarmHandler {
			attribute :>> sourceLineCount = 251 {
				doc /* Source: Luminary099/ALARM_AND_ABORT.agc, counted with comment lines and blank lines. */
			}
		}
		part displayInterface : AGCDisplayInterface {
			attribute :>> sourceLineCount = 3798 {
				doc /* Source: Luminary099/PINBALL_GAME_BUTTONS_AND_LIGHTS.agc, counted with comment lines and blank lines. */
			}
		}
		part descentPrograms : LunarDescentPrograms {
			attribute :>> sourceLineCount = 2033 {
				doc /* Source: Luminary099/THE_LUNAR_LANDING.agc (335 lines), Luminary099/LUNAR_LANDING_GUIDANCE_EQUATIONS.agc (1474 lines) and Luminary099/THROTTLE_CONTROL_ROUTINES.agc (224 lines). The count includes comment lines and blank lines. */
			}
		}
	}

	part def Comanche055 :> AGCFlightSoftware {
		doc /* The flight software of the Command Module: Colossus 2A, also named Comanche 055. It runs on the AGC of the Command Module (the CMC).
			Source: the README of the Apollo 11 source code repository and the file headers of the directory Comanche055 ("Part of the source code for Colossus 2A, AKA Comanche 055"). */
		attribute :>> programName = "Colossus 2A";
		attribute :>> revision = "055 of AGC program Comanche, number 2021113-051" {
			doc /* Source: the README of the Apollo 11 source code repository and the notation on the hardcopy in the file headers ("Assemble revision 055 of AGC program Comanche by NASA 2021113-051"). */
		}
		attribute :>> assemblyDate = "1969-04-01 10:28" {
			doc /* Source: the README of the Apollo 11 source code repository and the notation on the hardcopy in the file headers (10:28 APR. 1, 1969). The date is the date of the assembly of the program, not the date of the flight. */
		}
		attribute :>> sourceFileCount = 85 {
			doc /* Source: the directory Comanche055 of the Apollo 11 source code repository. It has 85 files with the extension .agc, MAIN.agc included. */
		}
		attribute :>> sourceLineCount = 65348 {
			doc /* Source: the 85 files of the directory Comanche055 of the Apollo 11 source code repository. The count is the number of lines of these files, with comment lines and blank lines. */
		}
		attribute :>> fixedMemoryWordsUsed = 36598 {
			doc /* Source: the octal listing Comanche055/Comanche055.binsource of the Virtual AGC project. The count is the number of words with an octal value (five octal digits) in the 36 banks of the listing. The listing has 36864 words (36 banks of 1024 words). It marks 266 words with @ (unused words). The count does not include these 266 words: 36598 + 266 = 36864. */
		}

		part executive : AGCExecutive {
			attribute :>> sourceLineCount = 496 {
				doc /* Source: Comanche055/EXECUTIVE.agc, counted with comment lines and blank lines. */
			}
		}
		part waitlist : AGCWaitlist {
			attribute :>> sourceLineCount = 556 {
				doc /* Source: Comanche055/WAITLIST.agc, counted with comment lines and blank lines. */
			}
		}
		part interpreter : AGCInterpreter {
			attribute :>> sourceLineCount = 3063 {
				doc /* Source: Comanche055/INTERPRETER.agc, counted with comment lines and blank lines. */
			}
		}
		part restartControl : AGCRestartControl {
			attribute :>> sourceLineCount = 1480 {
				doc /* Source: Comanche055/FRESH_START_AND_RESTART.agc, counted with comment lines and blank lines. */
			}
		}
		part alarmHandler : AGCAlarmHandler {
			attribute :>> sourceLineCount = 230 {
				doc /* Source: Comanche055/ALARM_AND_ABORT.agc, counted with comment lines and blank lines. */
			}
		}
		part displayInterface : AGCDisplayInterface {
			attribute :>> sourceLineCount = 3809 {
				doc /* Source: Comanche055/PINBALL_GAME_BUTTONS_AND_LIGHTS.agc, counted with comment lines and blank lines. */
			}
		}
	}

	part def LVDCFlightProgram :> SoftwareComponent {
		doc /* Assumption: the Launch Vehicle Digital Computer (LVDC) ran a flight program with the modules below. The source code of the program of Apollo 11 is lost, so the repository has none. The page "The Launch Vehicle Digital Computer" of the Virtual AGC project says that the program of Apollo 11 is not available. It names the application modules of the later programs of the Saturn IB and of the Saturn V. It also says that Apollo 10 and Apollo 11 probably flew a program revision that differs from the later general flight program. The model assumes that the program of Apollo 11 had similar modules. The module list is an assumption and is not the real module list. The page also names a preflight program that shared the memory with the flight program. The model does not include it. The model gives no size, count or other number for the program. The sequence of the time bases of the program is documented in TechnicalBehaviorPackage::InstrumentUnitBehavior (the launch sequencer). */

		part timeBaseScheduler : LVDCTimeBaseScheduler {
			doc /* Assumption: see LVDCTimeBaseScheduler. */
		}
		part missionExecutive : LVDCMissionExecutive {
			doc /* Assumption: see LVDCMissionExecutive. */
		}
		part accelerometerProcessing : LVDCAccelerometerProcessing {
			doc /* Assumption: see LVDCAccelerometerProcessing. */
		}
		part boostNavigation : LVDCBoostNavigation {
			doc /* Assumption: see LVDCBoostNavigation. */
		}
		part timeTiltGuidance : LVDCTimeTiltGuidance {
			doc /* Assumption: see LVDCTimeTiltGuidance. */
		}
		part iterativeGuidance : LVDCIterativeGuidance {
			doc /* Assumption: see LVDCIterativeGuidance. */
		}
		part cutoffLogic : LVDCCutoffLogic {
			doc /* Assumption: see LVDCCutoffLogic. */
		}
		part steeringMisalignmentCorrection : LVDCSteeringMisalignmentCorrection {
			doc /* Assumption: see LVDCSteeringMisalignmentCorrection. */
		}
		part minorLoopSupport : LVDCMinorLoopSupport {
			doc /* Assumption: see LVDCMinorLoopSupport. */
		}
	}

	part def LVDCTimeBaseScheduler :> SoftwareComponent {
		doc /* Assumption: this module starts the time bases of the flight program and times the events of the flight from the start of the latest time base. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page says that the launch vehicle flight evaluation reports divide a mission into the time bases T0 to T9, and that time base T0 is the Guidance Reference Release. The Saturn V Step-by-Step text of the repository also names the time bases as landmarks in the software. */
	}

	part def LVDCMissionExecutive :> SoftwareComponent {
		doc /* Assumption: this module controls the order of the other modules of the flight program. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a mission executive and an executive control program among the application modules of the flight programs of later missions. */
	}

	part def LVDCAccelerometerProcessing :> SoftwareComponent {
		doc /* Assumption: this module reads the accelerometers of the stable platform and processes the measured values. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists the modules accelerometer read and accelerometer processing among the application modules of the flight programs of later missions. */
	}

	part def LVDCBoostNavigation :> SoftwareComponent {
		doc /* Assumption: this module calculates the position and the velocity of the vehicle during the powered flight. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a boost navigation module among the application modules of the flight programs of later missions. The Saturn V Step-by-Step text of the repository says that the LVDC finds the location, the velocity and the orientation of the rocket from the measurements of the stable platform. */
	}

	part def LVDCTimeTiltGuidance :> SoftwareComponent {
		doc /* Assumption: this module gives the steering commands of the first part of the flight, before the iterative guidance starts. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a time tilt guidance module among the application modules of the flight programs of later missions. */
	}

	part def LVDCIterativeGuidance :> SoftwareComponent {
		doc /* Assumption: this module calculates the steering commands of the later part of the powered flight with the iterative guidance mode (closed loop guidance). The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists the iterative guidance mode among the application modules. The Saturn V Step-by-Step text of the repository also says that the program has an iterative guidance mode. */
	}

	part def LVDCCutoffLogic :> SoftwareComponent {
		doc /* Assumption: this module decides when the engines of the stages stop. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a cutoff logic module and cutoff prediction modules for the S-II and the S-IVB among the application modules of the flight programs of later missions. */
	}

	part def LVDCSteeringMisalignmentCorrection :> SoftwareComponent {
		doc /* Assumption: this module corrects the steering commands for the misalignment of the vehicle. The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists a steering misalignment correction module among the application modules of the flight programs of later missions. */
	}

	part def LVDCMinorLoopSupport :> SoftwareComponent {
		doc /* Assumption: this module supports the short, repeated cycle of the flight program (the minor loop). The basis is the page "The Launch Vehicle Digital Computer" of the Virtual AGC project. The page lists the modules minor loop support and minor loop error monitor among the application modules of the flight programs of later missions. */
	}

	view Luminary099StructureView {
		expose Luminary099::*;
		render asInterconnectionDiagram;
		filter @SysML::PartUsage;
	}
	view Comanche055StructureView {
		expose Comanche055::*;
		render asInterconnectionDiagram;
		filter @SysML::PartUsage;
	}
	view LVDCFlightProgramStructureView {
		expose LVDCFlightProgram::*;
		render asInterconnectionDiagram;
		filter @SysML::PartUsage;
	}
}
