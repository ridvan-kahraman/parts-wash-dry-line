(*==============================================================================
	Name		: FB_OperatorStation
	Brief		: Load or Unload Station Worked by the Operator
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Load or Unload Station Worked by the Operator

FUNCTION_BLOCK FB_OperatorStation

VAR_INPUT
	
	i_xStart			: BOOL;				// Start the Station Step From Idle (From PRG_Main)
	i_xIndexed			: BOOL;				// Transfer Done: Leave the Done Step
	i_xTransferActive	: BOOL;				// Transfer Moving: Tray Supervision Off
	i_xConfirm			: BOOL;				// Operator Confirm Button
	i_xTrayPresent		: BOOL;				// Tray on the Station
	i_xReset			: BOOL;				// Fault Reset (One Scan)
	i_stCfg				: ST_OperatorCfg;	// Station Configuration
	
END_VAR

VAR_OUTPUT
	
	o_eState		: EN_OperatorState;	// Current Step
	o_xDone			: BOOL;				// Station Ready for the Index
	o_xBusy			: BOOL;				// Waiting for the Operator
	o_xHasTray		: BOOL;				// A Tray Leaves This Station With the Next Index
	o_xLampOut		: BOOL;				// Operator Lamp: Action Needed
	o_xFaultFree	: BOOL := TRUE;		// Station Not In Fault
	o_eFault		: EN_StationFault;	// Station Fault Code
	
END_VAR

VAR
	
	l_eState		: EN_OperatorState;	// Current Step
	l_rtConfirm		: R_TRIG;			// Confirm Button Pressed
	l_tonTrayLost	: TON;				// Loaded Tray Gone Debounce
	l_tonTrayUnexp	: TON;				// Tray on the Emptied Station Debounce
	
END_VAR


// --- Supervision ---

l_rtConfirm(
	CLK	:= i_xConfirm);

l_tonTrayLost(
	IN	:= (l_eState = EN_OperatorState.Done) AND NOT i_xTransferActive AND o_xHasTray AND NOT i_xTrayPresent,
	PT	:= i_stCfg.tTrayDebounce);

l_tonTrayUnexp(
	IN	:= (l_eState = EN_OperatorState.Done) AND NOT i_xTransferActive AND NOT i_stCfg.xExpectTray AND i_xTrayPresent,
	PT	:= i_stCfg.tTrayDebounce);

IF l_eState <> EN_OperatorState.Fault THEN
	
	IF l_tonTrayLost.Q THEN
		
		o_eFault	:= EN_StationFault.TrayLost;
		l_eState	:= EN_OperatorState.Fault;
		
	ELSIF l_tonTrayUnexp.Q THEN
		
		o_eFault	:= EN_StationFault.TrayUnexpected;
		l_eState	:= EN_OperatorState.Fault;
		
	END_IF
	
END_IF



// --- Station Steps ---

CASE l_eState OF
	
	EN_OperatorState.Idle:
		
		IF i_xStart AND i_stCfg.xExpectTray THEN
			
			// Load: the Operator May Place A Tray, Then Confirms
			l_eState := EN_OperatorState.WaitConfirm;
			
		ELSIF i_xStart AND i_xTrayPresent THEN
			
			// Unload: the Operator Takes the Tray Off, Then Confirms
			l_eState := EN_OperatorState.WaitTray;
			
		ELSIF i_xStart THEN
			
			// Unload Without A Tray: Nothing to Do
			o_xHasTray	:= FALSE;
			l_eState	:= EN_OperatorState.Done;
			
		END_IF
		
	EN_OperatorState.WaitTray:
		
		IF NOT i_xTrayPresent THEN
			
			l_eState := EN_OperatorState.WaitConfirm;
			
		END_IF
		
	EN_OperatorState.WaitConfirm:
		
		IF NOT i_stCfg.xExpectTray AND i_xTrayPresent THEN
			
			// Tray Put Back on the Unload Station
			l_eState := EN_OperatorState.WaitTray;
			
		ELSIF l_rtConfirm.Q THEN
			
			o_xHasTray	:= i_stCfg.xExpectTray AND i_xTrayPresent;
			l_eState	:= EN_OperatorState.Done;
			
		END_IF
		
	EN_OperatorState.Done:
		
		IF i_xIndexed THEN
			
			o_xHasTray	:= FALSE;
			l_eState	:= EN_OperatorState.Idle;
			
		END_IF
		
	EN_OperatorState.Fault:
		
		IF i_xReset THEN
			
			o_eFault	:= EN_StationFault.None;
			o_xHasTray	:= FALSE;
			l_eState	:= EN_OperatorState.Idle;
			
		END_IF
	
ELSE
	
	// Unknown Step: Start Again From Idle
	o_xHasTray	:= FALSE;
	l_eState	:= EN_OperatorState.Idle;
	
END_CASE



// --- Outputs ---

o_eState		:= l_eState;
o_xDone			:= l_eState = EN_OperatorState.Done;
o_xBusy			:= (l_eState = EN_OperatorState.WaitTray) OR (l_eState = EN_OperatorState.WaitConfirm);
o_xLampOut		:= o_xBusy;
o_xFaultFree	:= l_eState <> EN_OperatorState.Fault;
