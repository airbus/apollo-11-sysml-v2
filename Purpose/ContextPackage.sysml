//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

package ContextPackage {

	private import SI::*;
	private import ISQ::*;
	private import ScalarValues::*;
	private import CoSMAPackage::*;
	private import CoSMAQuantitiesAndUnitsPackage::*;
	private import LogicalComponentsPackage::*;

	part def EarthEnvironment :> System {
		doc /* The starting and ending physical environment for the mission. */
		attribute surfaceGravity :> ISQ::acceleration = 1 [gn];
		attribute standardAtmosphericPressure :> ISQ::pressure = 101325 [pascal];
		attribute rotationalVelocity :> ISQ::speed = 465 [m/s] {
			doc /* The value at the equator. */
		}
		attribute reentryInterfaceAltitude :> ISQ::length = 122 ['km'];
	}

	part def CislunarSpaceEnvironment :> System {
		doc /* The physical environment between Earth and the Moon. */
		attribute ambientPressure :> ISQ::pressure = 3.2E-14 [pascal] {
			doc /* Approximate pressure of interplanetary space. */
		}
		attribute solarIrradiance :> ISQ::irradiance = 1361 [W/m^2];
		attribute backgroundTemperature :> ISQ::thermodynamicTemperature = 2.7 [K];
	}

	part def LunarEnvironment :> System {
		doc /* The destination physical environment. */
		attribute surfaceGravity :> ISQ::acceleration = 1.62 ['m⋅s⁻²'];
		attribute surfacePressure :> ISQ::pressure = 3E-10 [pascal];
		attribute maxDayTemperature :> ISQ::thermodynamicTemperature = 400 [K];
		attribute minNightTemperature :> ISQ::thermodynamicTemperature = 100 [K];
	}	

	part def LaunchSite :> System, GroundSupportSystem {
		doc /* The specific ground facility from which the mission originates.
			The Saturn V vehicles were launched from Launch Complex 39, on the grounds of the Kennedy Space Center (Chariots for Apollo, line 12126).
			The launch pad for Apollo 11 was Pad 39A (Saturn V Step-by-Step, line 851). The launch pad and the mobile launcher are not parts of this definition. They are parts of the ground segment in the technical layer.
			This definition keeps the VAB, the launch control center and the crawler-transporter. */
		attribute name: String = "John F. Kennedy Space Center";
		attribute location: String = "Merritt Island, Florida, USA";
		attribute geographicCoordinates: String = "28.57° N, 80.65° W" {
			doc /* No source in the repository gives these coordinates. */
		}
		
		part vehicleAssemblyBuilding : VehicleAssemblyBuilding;
		part launchControlCenter : LaunchControlCenter;
		part crawlerTransporter : CrawlerTransporter;
	}

	part def VehicleAssemblyBuilding :> System, GroundSupportSystem {
		doc /* The massive facility used to stack the space vehicle. */
	}

	part def LaunchControlCenter :> System, GroundSupportSystem {
		doc /* The facility for controlling the pre-launch and launch sequences. */
	}

	part def CrawlerTransporter :> System, GroundSupportSystem {
		doc /* The mobile platform used to move the rocket from the VAB to the launch pad. */
	}

	part def MissionControl :> System, GroundSupportSystem {
		doc /* The Earth-based command, control, and analysis center for post-launch operations. */
		attribute location: String = "Houston, Texas";
	}

	part def RecoveryForces :> System, GroundSupportSystem {
		doc /* The assets tasked with retrieving the crew and capsule after splashdown. */  
	}

	part def MannedSpaceFlightNetwork :> System, DataTransmissionNetwork {
		doc /* The Manned Space Flight Network (abbreviated MSFN, pronounced "misfin") was a set of tracking stations built to support the American Mercury, Gemini, Apollo, and Skylab space programs. */    	
	}

	part def DeepSpaceAntennaStation :> System {
		doc /* A large ground antenna that is not part of the Manned Space Flight Network. It can receive the television signal of the Lunar Module. */
		attribute location: String;
		attribute dishDiameter :> ISQ::length;
	}

	part def GoldstoneAntenna :> DeepSpaceAntennaStation {
		doc /* The 64-meter antenna at Goldstone, California. It received the television signal from the lunar surface when it was in line with the Lunar Module.
			Source: Chariots for Apollo (lines 15926-15942). */
		attribute :>> location = "Goldstone, California";
		attribute :>> dishDiameter = 64 [m] {
			doc /* Chariots for Apollo, lines 15928-15929. */
		}
	}

	part def ParkesAntenna :> DeepSpaceAntennaStation {
		doc /* The large antenna at Parkes, Australia. It was the other station for the television signal of the Lunar Module.
			The relay went from the Lunar Module to Parkes, to Sydney, over a satellite to Houston.
			Source: Chariots for Apollo (lines 15926-15942). The attribute dishDiameter has no value: the text of Chariots for Apollo (line 15933) says only that it is a similar dish to the one at Goldstone. */
		attribute :>> location = "Parkes, Australia";
	}

	part def Luna15 :> System {
		doc /* The unmanned Soviet spacecraft Luna 15. It was launched on 13 July 1969 and was to land on the Moon, collect a sample and return to Earth.
			It operated in lunar space at the same time as Apollo 11. Source: Chariots for Apollo (lines 16389-16390). */
	}

	part def Apollo11MissionContext :> Context {
		doc /* The elements outside the system of interest: the environments, Luna 15 and the two large antennas.
			The ground segment is inside the system. The facilities of the ground segment are parts of the technical layer.
			The definitions of the ground facilities in this package stay as the description of the facilities. */
		part earth : EarthEnvironment :> externalSystems;
		part cislunar : CislunarSpaceEnvironment :> externalSystems;
		part lunar : LunarEnvironment :> externalSystems;
		part luna15 : Luna15 :> externalSystems;
		part goldstoneAntenna : GoldstoneAntenna :> externalSystems;
		part parkesAntenna : ParkesAntenna :> externalSystems;
	}
}