(*==============================================================================
	Name		: FB_TwoEndActuator
	Brief		: Double-Acting Actuator With Two End Switches
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Double-Acting Actuator With Two End Switches

FUNCTION_BLOCK FB_TwoEndActuator IMPLEMENTS I_Actuator

VAR_INPUT
	
	i_xEnable		: BOOL;				// Coils and Move Supervision Enabled (FALSE: Hold Position)
	i_xActiveEnd	: BOOL;				// Active End Switch (Door Closed)
	i_xInactiveEnd	: BOOL;				// Inactive End Switch (Door Open)
	i_stCfg			: ST_ActuatorCfg;	// Actuator Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xActivateOut		: BOOL;				// Valve Coil Towards the Active End
	o_xDeactivateOut	: BOOL;				// Valve Coil Towards the Inactive End
	o_eFault			: EN_ActuatorFault;	// Latched Fault Code
	
END_VAR

VAR
	
	l_xCmdActive	: BOOL;			// Command: Move to the Active End
	l_xCmdInactive	: BOOL;			// Command: Move to the Inactive End
	l_xAtActive		: BOOL;			// Active End Reached Under the Active Command
	l_xAtInactive	: BOOL;			// Inactive End Reached Under the Inactive Command
	l_xFaultFree	: BOOL := TRUE;	// No Latched Fault
	l_tonMove		: TON;			// Move Timeout
	l_tonBothEnds	: TON;			// Both End Switches Debounce
	l_tonLost		: TON;			// Lost Position Debounce
	
END_VAR


// --- End Switch Supervision ---

l_tonMove(
	IN	:= i_xEnable AND l_xFaultFree AND ((l_xCmdActive AND NOT i_xActiveEnd) OR (l_xCmdInactive AND NOT i_xInactiveEnd)),
	PT	:= i_stCfg.tMoveTimeout);

l_tonBothEnds(
	IN	:= i_xActiveEnd AND i_xInactiveEnd,
	PT	:= i_stCfg.tDebounce);

// Remember the End Reached Under the Current Command
IF l_xCmdActive AND i_xActiveEnd AND NOT i_xInactiveEnd THEN
	
	l_xAtActive := TRUE;
	
END_IF

IF l_xCmdInactive AND i_xInactiveEnd AND NOT i_xActiveEnd THEN
	
	l_xAtInactive := TRUE;
	
END_IF

l_tonLost(
	IN	:= (l_xAtActive AND NOT i_xActiveEnd) OR (l_xAtInactive AND NOT i_xInactiveEnd),
	PT	:= i_stCfg.tDebounce);



// --- Fault Code ---

IF l_xFaultFree THEN
	
	IF l_tonBothEnds.Q THEN
		
		o_eFault := EN_ActuatorFault.BothEnds;
		
	ELSIF l_tonLost.Q THEN
		
		o_eFault := EN_ActuatorFault.LostPosition;
		
	ELSIF l_tonMove.Q AND l_xCmdActive THEN
		
		o_eFault := EN_ActuatorFault.NotClosed;
		
	ELSIF l_tonMove.Q AND l_xCmdInactive THEN
		
		o_eFault := EN_ActuatorFault.NotOpened;
		
	END_IF
	
	l_xFaultFree := o_eFault = EN_ActuatorFault.None;
	
END_IF



// --- Valve Coils ---

o_xActivateOut		:= i_xEnable AND l_xFaultFree AND l_xCmdActive;
o_xDeactivateOut	:= i_xEnable AND l_xFaultFree AND l_xCmdInactive;
