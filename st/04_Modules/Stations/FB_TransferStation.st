(*==============================================================================
	Name		: FB_TransferStation
	Brief		: Tray Transfer: Moves Every Tray One Position Forward
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Tray Transfer: Moves Every Tray One Position Forward

FUNCTION_BLOCK FB_TransferStation

VAR_INPUT
	
	i_xStart		: BOOL;				// Start One Index From Idle (All Stations Done)
	i_xRelease		: BOOL;				// Stations Left the Done Step: Back to Idle
	i_xHold			: BOOL;				// Pause the Index, Motor Stops
	i_xDoorsOpen	: BOOL;				// All Chamber Doors at the Open End
	i_xAtPosition	: BOOL;				// Index Position Sensor
	i_xReset		: BOOL;				// Fault Reset (One Scan)
	i_stCfg			: ST_ActuatorCfg;	// Drive Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xMotorOut		: BOOL;				// Drive Motor Contactor
	o_eState		: EN_TransferState;	// Current Step
	o_xDone			: BOOL;				// Index Done
	o_xBusy			: BOOL;				// Index Move Running or Paused
	o_xFaultFree	: BOOL := TRUE;		// Transfer Not In Fault
	o_eFault		: EN_StationFault;	// Transfer Fault Code
	o_eDriveFault	: EN_ActuatorFault;	// Drive Fault Code
	
END_VAR

VAR
	
	l_fbDrive	: FB_IndexDrive;	// Transfer Drive
	l_eState	: EN_TransferState;	// Current Step
	l_xMoving	: BOOL;				// Step Leaving or Indexing
	
END_VAR


// --- Drive ---

IF i_xReset AND (l_eState = EN_TransferState.Fault) THEN
	
	l_fbDrive.Reset();
	
END_IF

l_fbDrive(
	i_xEnable		:= NOT i_xHold,
	i_xAtPosition	:= i_xAtPosition,
	i_stCfg			:= i_stCfg);

l_xMoving := (l_eState = EN_TransferState.Leaving) OR (l_eState = EN_TransferState.Indexing);



// --- Fault Entry ---

IF l_eState <> EN_TransferState.Fault THEN
	
	IF NOT l_fbDrive.IsFaultFree THEN
		
		o_eFault := EN_StationFault.DeviceFault;
		
	ELSIF l_xMoving AND NOT i_xDoorsOpen THEN
		
		o_eFault := EN_StationFault.DoorNotSafe;
		
	END_IF
	
	IF o_eFault <> EN_StationFault.None THEN
		
		l_fbDrive.Deactivate();
		l_eState := EN_TransferState.Fault;
		
	END_IF
	
END_IF



// --- Index Steps ---

CASE l_eState OF
	
	EN_TransferState.Idle:
		
		IF i_xStart AND i_xDoorsOpen THEN
			
			l_fbDrive.Activate();
			l_eState := EN_TransferState.Leaving;
			
		END_IF
		
	EN_TransferState.Leaving:
		
		IF l_fbDrive.o_xLeft THEN
			
			l_eState := EN_TransferState.Indexing;
			
		END_IF
		
	EN_TransferState.Indexing:
		
		IF l_fbDrive.IsInactive THEN
			
			l_eState := EN_TransferState.Done;
			
		END_IF
		
	EN_TransferState.Done:
		
		IF i_xRelease THEN
			
			l_eState := EN_TransferState.Idle;
			
		END_IF
		
	EN_TransferState.Fault:
		
		l_fbDrive.Deactivate();
		
		IF i_xReset AND l_fbDrive.IsFaultFree THEN
			
			// The Index Starts Again From Idle
			o_eFault	:= EN_StationFault.None;
			l_eState	:= EN_TransferState.Idle;
			
		END_IF
	
ELSE
	
	// Unknown Step: Stop Safely
	l_fbDrive.Deactivate();
	o_eFault	:= EN_StationFault.DeviceFault;
	l_eState	:= EN_TransferState.Fault;
	
END_CASE



// --- Outputs ---

o_xMotorOut		:= l_fbDrive.o_xMotorOut;
o_eState		:= l_eState;
o_xDone			:= l_eState = EN_TransferState.Done;
o_xBusy			:= l_xMoving;
o_xFaultFree	:= l_eState <> EN_TransferState.Fault;
o_eDriveFault	:= l_fbDrive.o_eFault;
