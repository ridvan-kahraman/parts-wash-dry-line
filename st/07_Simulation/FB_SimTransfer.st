(*==============================================================================
	Name		: FB_SimTransfer
	Brief		: Simulated Transfer Drive With An Index Position Sensor
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Simulated Transfer Drive With An Index Position Sensor

FUNCTION_BLOCK FB_SimTransfer

VAR_INPUT
	
	i_xMotorOn			: BOOL;	// Drive Contactor (From the PLC)
	i_xNoIndexSensor	: BOOL;	// Fault Injection: Drive Jammed Between Two Positions
	
END_VAR

VAR_OUTPUT
	
	o_xAtPos	: BOOL;	// Index Position Sensor
	o_xArrived	: BOOL;	// Next Position Reached: Trays Moved (One Scan)
	
END_VAR

VAR
	
	l_rTravel	: REAL;	// Travel Since the Last Position (s at Full Speed)
	l_xArrived	: BOOL;	// Next Position Reached, Waiting for the Motor to Stop
	l_rDt		: REAL;	// Scan Time (s)
	l_tNow		: TIME;	// System Time of This Scan
	l_tLast		: TIME;	// System Time of the Last Scan
	
END_VAR

VAR CONSTANT
	
	c_rLeave	: REAL := 0.5;	// Travel Until the Sensor Goes Off (s)
	c_rArrive	: REAL := 3.0;	// Travel Until the Next Position (s)
	c_rJam		: REAL := 0.6;	// Travel Where A Jammed Drive Stops (s)
	
END_VAR


// --- Scan Time ---

l_tNow	:= TIME();
l_rDt	:= LIMIT(REAL#0.0, TIME_TO_REAL(l_tNow - l_tLast) / REAL#1000.0, REAL#1.0);
l_tLast	:= l_tNow;



// --- Travel ---

IF i_xMotorOn AND NOT l_xArrived THEN
	
	l_rTravel := l_rTravel + l_rDt;
	
END_IF

IF i_xNoIndexSensor THEN
	
	l_rTravel := MIN(l_rTravel, c_rJam);
	
END_IF

o_xArrived := FALSE;

IF (l_rTravel >= c_rArrive) AND NOT l_xArrived THEN
	
	l_xArrived	:= TRUE;
	o_xArrived	:= TRUE;
	
END_IF

IF NOT i_xMotorOn AND l_xArrived THEN
	
	l_rTravel	:= 0.0;
	l_xArrived	:= FALSE;
	
END_IF

o_xAtPos := (l_rTravel < c_rLeave) OR l_xArrived;
