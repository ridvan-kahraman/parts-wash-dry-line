(*==============================================================================
	Name		: FB_IndexDrive
	Brief		: Transfer Drive That Stops on the Next Index Position
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Transfer Drive That Stops on the Next Index Position

FUNCTION_BLOCK FB_IndexDrive IMPLEMENTS I_Actuator

VAR_INPUT
	
	i_xEnable		: BOOL;				// Motor Enabled (FALSE: Hold, Motor Stops)
	i_xAtPosition	: BOOL;				// Index Position Sensor
	i_stCfg			: ST_ActuatorCfg;	// Drive Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xMotorOut	: BOOL;				// Drive Motor Contactor
	o_xLeft		: BOOL;				// Drive Has Left the Start Position
	o_eFault	: EN_ActuatorFault;	// Latched Fault Code
	
END_VAR

VAR
	
	l_xRun			: BOOL;			// Index Move Requested
	l_xLeft			: BOOL;			// Position Sensor Seen Off Since the Start
	l_xInPos		: BOOL;			// Drive Stopped at An Index Position
	l_xFaultFree	: BOOL := TRUE;	// No Latched Fault
	l_rtAtPos		: R_TRIG;		// Index Position Reached
	l_tonLeave		: TON;			// Leave Position Timeout
	l_tonIndex		: TON;			// Index Move Timeout
	l_tonLost		: TON;			// Lost Position Debounce
	
END_VAR


// --- Index Move ---

l_rtAtPos(
	CLK	:= i_xAtPosition);

IF l_xRun AND NOT i_xAtPosition THEN
	
	l_xLeft := TRUE;
	
END_IF

IF l_xRun AND l_xLeft AND l_rtAtPos.Q THEN
	
	// Next Index Position Reached: Stop
	l_xRun		:= FALSE;
	l_xLeft		:= FALSE;
	l_xInPos	:= TRUE;
	
ELSIF NOT l_xRun AND i_xAtPosition THEN
	
	l_xInPos := TRUE;
	
END_IF



// --- Move Supervision ---

l_tonLeave(
	IN	:= i_xEnable AND l_xRun AND NOT l_xLeft,
	PT	:= i_stCfg.tLeaveTimeout);

l_tonIndex(
	IN	:= i_xEnable AND l_xRun AND l_xLeft,
	PT	:= i_stCfg.tMoveTimeout);

l_tonLost(
	IN	:= l_xInPos AND NOT l_xRun AND NOT i_xAtPosition,
	PT	:= i_stCfg.tDebounce);



// --- Fault Code ---

IF l_xFaultFree THEN
	
	IF l_tonLeave.Q THEN
		
		o_eFault := EN_ActuatorFault.NotLeft;
		
	ELSIF l_tonIndex.Q THEN
		
		o_eFault := EN_ActuatorFault.NotIndexed;
		
	ELSIF l_tonLost.Q THEN
		
		o_eFault := EN_ActuatorFault.LostPosition;
		
	END_IF
	
	l_xFaultFree := o_eFault = EN_ActuatorFault.None;
	
END_IF

IF NOT l_xFaultFree THEN
	
	l_xRun := FALSE;
	
END_IF



// --- Motor ---

o_xMotorOut	:= i_xEnable AND l_xRun AND l_xFaultFree;
o_xLeft		:= l_xLeft;
