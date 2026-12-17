//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package TechnicalPortsPackage {
	
	private import SI::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;

	item def StructuralLoad { doc /* Represents the transfer of physical forces (compression, tension, torsion). */ }
	item def CommandSignal { doc /* Represents a discrete command or electrical signal. */ }
	item def TelemetryData { doc /* Represents a flow of vehicle health and status data. */ }
	item def ElectricalPower { doc /* Represents a flow of electrical energy. */ }
	item def LifeSupportFlows { doc /* Represents a flow of oxygen, water, and thermal control fluids. */ }
	item def DisplayData { doc /* Represents the data that the guidance computer sends to the display of the DSKY: the digits, the signs and the indicator lamps. Source: Luminary 099 file INPUT_OUTPUT_CHANNEL_BIT_DESCRIPTIONS.agc (channels 10 and 11, the relays and the indicators of the display system). */ }
	item def InertialData { doc /* Represents the data of the inertial measurement unit for the computer: the changes of the attitude and of the motion of the vehicle. Source: SBS lines 4371-4397 (the IMU detects changes to the attitude and the motion and sends them to the computer). */ }

	port def PayloadInterfacePort {
		doc /* Defines the connection point on the launch vehicle that structurally supports and electrically interfaces with the spacecraft payload before separation. */
		inout item loads : StructuralLoad;
		out item commands : CommandSignal;
		in item telemetry : TelemetryData;
		out item power : ElectricalPower;
	}

	port def StagingPort {
		doc /* A single definition for a staging interface port, viewed from the 'source' (lower) stage. */
		inout item loads : StructuralLoad;
		out item commands : CommandSignal;
	}
	
	port def ControlPort {
		doc /* A single definition for a guidance interface port, viewed from the 'controller' (e.g., Instrument Unit). */
		out item guidanceCmds : CommandSignal;
		out item thrustCmds : CommandSignal;
		in item telemetry : TelemetryData;
		out item power : ElectricalPower;
	}

	port def UmbilicalPort {
		doc /* A single definition for an umbilical port, viewed from the 'supplier' (e.g., Service Module). */
		out item power : ElectricalPower;
		out item lifeSupport : LifeSupportFlows;
		inout item dataAndControl : CommandSignal;
	}
	
	port def DockingPort {
		doc /* A symmetric port for docking, where flows can be bidirectional. */
		inout item loads : StructuralLoad;
		inout item power : ElectricalPower;
		inout item data : TelemetryData;
	}

	port def LMStagingPort {
		doc /* A single definition for the Lunar Module staging port, viewed from the 'platform' (Descent Stage). */
		inout item loads : StructuralLoad;
		out item commands : CommandSignal;
		out item power : ElectricalPower;
		out item data : TelemetryData;
	}
	
	port def EVAUmbilicalPort {
		doc /* A single definition for the spacesuit umbilical, viewed from the 'supplier' (the PLSS backpack). */
		out item lifeSupport : LifeSupportFlows;
		out item power : ElectricalPower;
		inout item commsAndData : TelemetryData;
	}
	
	port def LaunchEscapeSystemPort {
		doc /* Defines the connection point on the Command Module that supports and controls the LES. */
		inout item loads : StructuralLoad;
		out item abortSignal : CommandSignal;
		out item jettisonSignal : CommandSignal;
	}
	
	interface def StagingInterface {
		doc /* Defines the contract for a connection between two rocket stages. */
		end source : StagingPort;
		end target : ~StagingPort;
	}
	
	port def DSKYPort {
		doc /* A single definition for the port between a guidance computer and a DSKY, viewed from the 'computer' (the AGC). The computer sends the data for the display. The keyboard of the DSKY sends one key code for each key press. Source: SBS lines 4099-4100 and 4260-4264 (the computer talks to the crew through the DSKY), Luminary 099 file INPUT_OUTPUT_CHANNEL_BIT_DESCRIPTIONS.agc (channel 15, key code input from the keyboard of the DSKY). */
		out item displayData : DisplayData;
		in item keyCodes : CommandSignal;
	}

	port def IMUPort {
		doc /* A single definition for the port between a guidance computer and an inertial measurement unit (IMU), viewed from the 'computer' (the AGC). The computer sends commands to the IMU, for example to align it or to torque its gyroscopes. The IMU sends the changes of attitude and motion, and discrete status signals (for example IMU operate and IMU fail). Source: SBS lines 4371-4397, Luminary 099 files INPUT_OUTPUT_CHANNEL_BIT_DESCRIPTIONS.agc (channels 12, 14 and 30) and IMU_MODE_SWITCHING_ROUTINES.agc. */
		out item commands : CommandSignal;
		in item inertialData : InertialData;
		in item statusSignals : CommandSignal;
	}

	interface def GuidanceInterface {
		doc /* Defines the contract for a connection between a controller (IU) and a controlled component (S-IVB). */
		end controller : ControlPort;
		end controlled : ~ControlPort;

		attribute telemetryLatency :> ISQ::duration {
			doc /* The delay of a telemetry message from the controlled part to the controller. Requirement CLR-R039 limits it. */
		}
		flow of CommandSignal from controller.guidanceCmds to controlled.guidanceCmds;
		flow of CommandSignal from controller.thrustCmds to controlled.thrustCmds;
		flow of TelemetryData from controlled.telemetry to controller.telemetry;
		flow of ElectricalPower from controller.power to controlled.power;
	}
	
	interface def DSKYInterface {
		doc /* Defines the contract for the connection between a guidance computer and a DSKY. */
		end computer : DSKYPort;
		end panel : ~DSKYPort;

		flow of DisplayData from computer.displayData to panel.displayData;
		flow of CommandSignal from panel.keyCodes to computer.keyCodes;
	}

	interface def IMUInterface {
		doc /* Defines the contract for the connection between a guidance computer and an inertial measurement unit. */
		end computer : IMUPort;
		end imu : ~IMUPort;

		flow of CommandSignal from computer.commands to imu.commands;
		flow of InertialData from imu.inertialData to computer.inertialData;
		flow of CommandSignal from imu.statusSignals to computer.statusSignals;
	}

	interface def CSMInterface {
		doc /* Defines the contract for the umbilical connection between the Command and Service Modules. */
		end supplier : UmbilicalPort;
		end consumer : ~UmbilicalPort;

		attribute voltageDrop :> ratio {
			doc /* The voltage drop of the power flow from the supplier to the consumer, as a fraction of the supply voltage. Requirement CLR-R040 limits it. */
		}
		flow of ElectricalPower from supplier.power to consumer.power;
		flow of LifeSupportFlows from supplier.lifeSupport to consumer.lifeSupport;
	}
	
	interface def DockingInterface {
		doc /* Defines the contract for a symmetric docking connection between two vehicles. */
		end vehicle1 : DockingPort;
		end vehicle2 : DockingPort;
	}
	
	interface def LMStagingInterface {
		doc /* Defines the contract for the connection between the two stages of the Lunar Module. */
		end platform : LMStagingPort;
		end ascender : ~LMStagingPort;
	}
	
	interface def EVAInterface {
		doc /* Defines the contract for the connection between the spacesuit and its life support backpack. */
		end plss : EVAUmbilicalPort;
		end psa : ~EVAUmbilicalPort;
	}	
	
	interface def LVPayloadInterface {
		doc /* Defines the contract for the primary connection between the launch vehicle (Instrument Unit) and the spacecraft payload (SLA). */
		end launchVehicle : PayloadInterfacePort;
		end payload : ~PayloadInterfacePort;
	}	
	
	interface def LESInterface {
		doc /* Defines the contract for the connection between the Command Module and the Launch Escape System. */
		end commandModule : LaunchEscapeSystemPort;
		end launchEscapeSystem : ~LaunchEscapeSystemPort;
	}	

}