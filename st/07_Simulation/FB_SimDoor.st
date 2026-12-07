(*==============================================================================
	Name		: FB_SimDoor
	Brief		: Simulated Chamber Door With Two End Switches
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Simulated Chamber Door With Two End Switches

FUNCTION_BLOCK FB_SimDoor

VAR_INPUT
	
	i_xCloseOut			: BOOL;	// Valve Coil Close (From the PLC)
	i_xOpenOut			: BOOL;	// Valve Coil Open (From the PLC)
	i_xClosedStuckOff	: BOOL;	// Fault Injection: Closed Switch Stays Off
	
END_VAR

VAR_OUTPUT
	
	o_xClosed	: BOOL;			// Closed End Switch
	o_xOpen		: BOOL := TRUE;	// Open End Switch
	
END_VAR

VAR
	
	l_xClosedPos	: BOOL;			// Door at the Closed End
	l_xOpenPos		: BOOL := TRUE;	// Door at the Open End
	l_tonClose		: TON;			// Travel Time to the Closed End
	l_tonOpen		: TON;			// Travel Time to the Open End
	
END_VAR

VAR CONSTANT
	
	c_tTravel	: TIME := T#1500MS;	// Door Travel Time
	
END_VAR


// --- Door Travel ---

l_tonClose(
	IN	:= i_xCloseOut AND NOT i_xOpenOut,
	PT	:= c_tTravel);

l_tonOpen(
	IN	:= i_xOpenOut AND NOT i_xCloseOut,
	PT	:= c_tTravel);

IF i_xCloseOut AND NOT i_xOpenOut THEN
	
	l_xOpenPos := FALSE;
	
END_IF

IF i_xOpenOut AND NOT i_xCloseOut THEN
	
	l_xClosedPos := FALSE;
	
END_IF

IF l_tonClose.Q THEN
	
	l_xClosedPos := TRUE;
	
END_IF

IF l_tonOpen.Q THEN
	
	l_xOpenPos := TRUE;
	
END_IF



// --- End Switches ---

o_xClosed	:= l_xClosedPos AND NOT i_xClosedStuckOff;
o_xOpen		:= l_xOpenPos;
