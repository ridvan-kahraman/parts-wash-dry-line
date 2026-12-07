(*==============================================================================
	Name		: FB_SimThermal
	Brief		: Simulated Heated Zone With A First-Order Temperature and A 4-20 mA Sensor
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Simulated Heated Zone With A First-Order Temperature and A 4-20 mA Sensor

FUNCTION_BLOCK FB_SimThermal

VAR_INPUT
	
	i_xHeaterOn		: BOOL;	// Heater Contactor (From the PLC)
	i_xNoHeat		: BOOL;	// Fault Injection: Heater Does Not Heat
	i_xWireBreak	: BOOL;	// Fault Injection: Sensor Wire Break
	i_rHeatTarget	: REAL;	// Temperature the Heater Would Reach (degC)
	i_rTauHeat		: REAL;	// Time Constant While Heating (s)
	i_rTauCool		: REAL;	// Time Constant With the Heater Off (s)
	
END_VAR

VAR_OUTPUT
	
	o_rTemp		: REAL;	// Simulated Temperature (degC)
	o_rSignalMa	: REAL;	// Sensor Signal (mA)
	
END_VAR

VAR
	
	l_rTemp		: REAL := 20.0;	// Zone Temperature (degC)
	l_rTarget	: REAL;			// Target Temperature of the Zone (degC)
	l_rTau		: REAL;			// Active Time Constant (s)
	l_rDt		: REAL;			// Scan Time (s)
	l_tNow		: TIME;			// System Time of This Scan
	l_tLast		: TIME;			// System Time of the Last Scan
	
END_VAR

VAR CONSTANT
	
	c_rAmbient	: REAL := 20.0;		// Ambient Temperature (degC)
	c_rSensMax	: REAL := 150.0;	// Sensor Range End (degC)
	
END_VAR


// --- Scan Time ---

l_tNow	:= TIME();
l_rDt	:= LIMIT(REAL#0.0, TIME_TO_REAL(l_tNow - l_tLast) / REAL#1000.0, REAL#1.0);
l_tLast	:= l_tNow;



// --- First-Order Temperature ---

IF i_xHeaterOn AND NOT i_xNoHeat THEN
	
	l_rTarget	:= i_rHeatTarget;
	l_rTau		:= i_rTauHeat;
	
ELSE
	
	l_rTarget	:= c_rAmbient;
	l_rTau		:= i_rTauCool;
	
END_IF

IF l_rTau > REAL#0.0 THEN
	
	l_rTemp := l_rTemp + (l_rTarget - l_rTemp) * l_rDt / l_rTau;
	
END_IF



// --- Sensor Signal ---

o_rTemp := l_rTemp;

IF i_xWireBreak THEN
	
	o_rSignalMa := 0.0;
	
ELSE
	
	o_rSignalMa := REAL#4.0 + l_rTemp * REAL#16.0 / c_rSensMax;
	
END_IF
