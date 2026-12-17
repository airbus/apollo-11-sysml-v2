//
// Copyright (c) 2026 AIRBUS and its affiliates.
// This Source Code Form is subject to the terms of the Mozilla Public
// License, v. 2.0. If a copy of the MPL was not distributed with this
// file, You can obtain one at http://mozilla.org/MPL/2.0/.
//

library package CoSMAQuantitiesAndUnitsPackage {
	
	private import NumericalFunctions::*;
	private import ISQ::*;
	private import SI::*;
	private import MeasurementReferences::*;
	private import Quantities::*;
	private import Base::DataValue;
	
	attribute def RatioValue :> MeasurementReferences::DimensionOneValue {
		doc /* Quantity of dimension one value that represents a ratio */
		attribute :>> num: ScalarValues::Real;
		attribute :>> mRef: RatioUnit;
	}

	attribute ratio : RatioValue nonunique :> Quantities::scalarQuantities;
	attribute def RatioUnit :> MeasurementReferences::DimensionOneUnit;

	attribute <'%'> 'per cent' : RatioUnit {
		attribute :>> unitConversion: ConversionByConvention {
			:>> referenceUnit = MeasurementReferences::one;
			:>> conversionFactor = 0.01;
		}
	}

	attribute def GravitationalParameterUnit :> DerivedUnit {
		private attribute lengthPF: QuantityPowerFactor[1] { :>> quantity = isq.L; :>> exponent = 3; }
		private attribute durationPF: QuantityPowerFactor[1] { :>> quantity = isq.T; :>> exponent = -2; }
		attribute :>> quantityDimension { :>> quantityPowerFactors = (lengthPF, durationPF); }
	}

	attribute def GravitationalParameterValue :> ScalarQuantityValue {
		doc
		/*
		* application domain: celestial mechanics
		* name: Standard gravitational parameter
		* measurement unit(s): m^3*s^-2
		* tensor order: 0
		*/
		attribute :>> num: Real;
		attribute :>> mRef: GravitationalParameterUnit[1];
	}

	attribute gravitationalParameter: GravitationalParameterValue[*] nonunique :> scalarQuantities;
	attribute <'m³⋅s⁻²'> 'metre to the power 3 second to the power minus 2' : GravitationalParameterUnit = m^3*s^-2;

	attribute <kN> kilonewton : ForceUnit { :>> unitConversion: ConversionByPrefix { :>> prefix = kilo; :>> referenceUnit = N; } }
	attribute <kPa> kilopascal : PressureUnit { :>> unitConversion: ConversionByPrefix { :>> prefix = kilo; :>> referenceUnit = Pa; } }
	attribute <MN> meganewton : ForceUnit { :>> unitConversion: ConversionByPrefix { :>> prefix = mega; :>> referenceUnit = N; } }
	attribute <gn> standardgravity : AccelerationUnit {:>> unitConversion: ConversionByConvention { :>> referenceUnit = 'm⋅s⁻²'; :>> conversionFactor = 9.80665; :>> isExact = true; }}
	attribute <fps> framespersecond : FrequencyUnit;
	attribute <kB> kilobyte : StorageCapacityUnit { :>> unitConversion: ConversionByPrefix { :>> prefix = kilo; :>> referenceUnit = B; } }
	attribute <yr> year : TimeUnit {:>> unitConversion: ConversionByConvention { :>> referenceUnit = 's'; :>> conversionFactor = 31536000; :>> isExact = false; }}
	attribute <'kB/d'> 'kilobyte per day' : TransferRateUnit = kB/d;
	attribute <'kg/d'> 'kilogram per day' : MassFlowRateUnit = kg/d;

	attribute def RatioRateUnit :> DerivedUnit {
		private attribute durationPF: QuantityPowerFactor[1] { :>> quantity = isq.T; :>> exponent = -1; }
		attribute :>> quantityDimension { :>> quantityPowerFactors = durationPF; }
	}

	attribute def RatioRateValue :> ScalarQuantityValue {
		doc /* Quantity of dimension time to the power minus 1 that represents the change of a ratio per unit of time */
		attribute :>> num: Real;
		attribute :>> mRef: RatioRateUnit[1];
	}

	attribute ratioRate: RatioRateValue[*] nonunique :> scalarQuantities;
	attribute <'%/h'> 'per cent per hour' : RatioRateUnit = '%'/h;

	attribute def CurrencyUnit :> SimpleUnit {
		private attribute currencyPF: QuantityPowerFactor[1] { :>> quantity = Currency; :>> exponent = 1; }
		attribute :>> quantityDimension { :>> quantityPowerFactors = currencyPF; }
	}

	attribute def CurrencyValue :> ScalarQuantityValue {
		doc
		/*
		* application domain: generic
		* name: Currency
		* measurement unit(s): $
		* tensor order: 0
		*/
		attribute :>> num: Real;
		attribute :>> mRef: CurrencyUnit[1];
	}

	attribute Currency: CurrencyValue[1]; 
	attribute currency: CurrencyValue[*] nonunique :> scalarQuantities;
	attribute <'$'> dollar : CurrencyUnit;
	attribute <'€'> euro : CurrencyUnit;

	attribute def SpecificImpulseValue :> ScalarQuantityValue {
		doc
		/*
		* application domain: rocket engineering
		* name: Specific Impulse
		* measurement unit(s): s
		* tensor order: 0
		*/
		attribute :>> num: Real;
		attribute :>> mRef: DurationUnit[1];
	}

	attribute SpecificImpulse: SpecificImpulseValue[1]; 
	attribute specificImpulse: SpecificImpulseValue[*] nonunique :> scalarQuantities;    

	calc <ln> naturalLogarithm {
		doc /* The natural logarithm of x for x greater than zero. The standard library has no logarithm. The calculation takes the root of order 1024 of x and uses the series of the inverse hyperbolic tangent: ln(x) = 2048 * (u + u^3/3 + u^5/5 + u^7/7) with u = (z - 1) / (z + 1) and z = x^(1/1024). The relative error is below 1E-12 for x between 0.01 and 1000. */
		in x: DataValue[1];
		attribute z: DataValue[1] = x ^ (1.0 / 1024.0);
		attribute u: DataValue[1] = (z - 1.0) / (z + 1.0);
		return : DataValue[1] = 2048.0 * (u + u ^ 3 / 3.0 + u ^ 5 / 5.0 + u ^ 7 / 7.0);
	}
	calc <exp> exponential {
		doc /* The exponential function of x. The standard library has no exponential function. The calculation takes the Taylor polynomial of degree 4 of t = x / 1024 and raises it to the power 1024. The relative error is below 1E-12 for the absolute value of x up to 1. */
		in x: DataValue[1];
		attribute t: DataValue[1] = x / 1024.0;
		return : DataValue[1] = (1.0 + t + t ^ 2 / 2.0 + t ^ 3 / 6.0 + t ^ 4 / 24.0) ^ 1024;
	}
}