(*==============================================================================
	Name		: FB_DryerStation
	Brief		: Dryer: Close Door, Dry With Hot Air, Cool Down, Open Door
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Dryer: Close Door, Dry With Hot Air, Cool Down, Open Door

FUNCTION_BLOCK FB_DryerStation

VAR_INPUT
	
	i_xStart		: BOOL;			// Start the Cycle From Idle (From PRG_Main)
	i_xIndexed		: BOOL;			// Transfer Done: Leave the Done Step
	i_xHold			: BOOL;			// Pause the Cycle
	i_xReset		: BOOL;			// Fault Reset (One Scan)
	i_xDoorClosed	: BOOL;			// Door Closed Switch
	i_xDoorOpen		: BOOL;			// Door Open Switch
	i_xTrayPresent	: BOOL;			// Tray In the Dryer
	i_xAirflowOk	: BOOL;			// Airflow Switch
	i_rTempMa		: REAL;			// Air Temperature Signal (mA)
	i_stCfg			: ST_DryerCfg;	// Dryer Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xDoorCloseOut	: BOOL;				// Door Valve Coil Close
	o_xDoorOpenOut	: BOOL;				// Door Valve Coil Open
	o_xHeaterOut	: BOOL;				// Air Heater Contactor
	o_xFanOut		: BOOL;				// Fan Contactor
	o_eState		: EN_DryerState;	// Current Step
	o_xDone			: BOOL;				// Cycle Done, Door Open
	o_xBusy			: BOOL;				// Cycle Running or Paused
	o_xDoorOpen		: BOOL;				// Door at the Open End
	o_xHasTray		: BOOL;				// A Tray Is Processed In This Cycle
	o_rTemp			: REAL;				// Air Temperature (degC)
	o_xFaultFree	: BOOL := TRUE;		// Station Not In Fault
	o_eFault		: EN_StationFault;	// Station Fault Code
	o_eDoorFault	: EN_ActuatorFault;	// Door Fault Code
	o_eSensFault	: EN_TempSensFault;	// Temperature Sensor Fault Code
	o_eHeaterFault	: EN_HeaterFault;	// Heater Fault Code
	o_eFanFault		: EN_FanFault;		// Fan Fault Code
	
END_VAR

VAR
	
	l_fbDoor		: FB_TwoEndActuator;	// Dryer Door
	l_fbSens		: FB_TempSensor;		// Air Temperature Sensor
	l_fbHeater		: FB_HysteresisHeater;	// Air Heater
	l_fbFan			: FB_AirFan;			// Fan
	l_tofFan		: TOF;					// Fan After-Run When the Fan Request Ends
	l_eState		: EN_DryerState;		// Current Step
	l_eLastState	: EN_DryerState;		// Step of the Last Scan
	l_eHoldReturn	: EN_DryerState;		// Step to Resume After Hold
	l_tonStep		: TON;					// Step Timer, Restarts on Every Step Change
	l_tonTrayLost	: TON;					// Tray Lost Debounce
	l_xCfgValid		: BOOL;					// Configuration Valid
	l_xDevicesOk	: BOOL;					// No Device Fault
	l_xRunning		: BOOL;					// Step Between Door Closing and Door Opening
	l_xFanRequest	: BOOL;					// Fan Request of the Current Step
	l_xHeatRequest	: BOOL;					// Heater Request of the Current Step
	
END_VAR

VAR CONSTANT
	
	c_tStepMax	: TIME := T#24H;	// Step Timer Preset (Only the Elapsed Time Is Used)
	
END_VAR


// --- Step Timer and Step Groups ---

l_xCfgValid := FN_ValDryerCfg(
	i_stCfg	:= i_stCfg);

l_tonStep(
	IN	:= l_eState = l_eLastState,
	PT	:= c_tStepMax);

l_eLastState := l_eState;

CASE l_eState OF
	
	EN_DryerState.DoorClosing..EN_DryerState.DoorOpening:	// Door Closing to Door Opening
		
		l_xRunning := TRUE;
	
ELSE
	
	l_xRunning := FALSE;
	
END_CASE



// --- Devices ---

IF i_xReset AND (l_eState = EN_DryerState.Fault) THEN
	
	l_fbDoor.Reset();
	
END_IF

// The Fan Keeps Running for the Cool-Down Time After Every Stop, Also After A Fault
l_tofFan(
	IN	:= l_xFanRequest,
	PT	:= i_stCfg.tCoolDown);

l_fbDoor(
	i_xEnable		:= (l_eState <> EN_DryerState.Hold) AND (l_eState <> EN_DryerState.Fault),
	i_xActiveEnd	:= i_xDoorClosed,
	i_xInactiveEnd	:= i_xDoorOpen,
	i_stCfg			:= i_stCfg.stDoor);

l_fbSens(
	i_rSignalMa	:= i_rTempMa,
	i_xReset	:= i_xReset,
	i_stCfg		:= i_stCfg.stTempSens);

l_fbFan(
	i_xRun				:= l_tofFan.Q,
	i_xAirflowOk		:= i_xAirflowOk,
	i_xReset			:= i_xReset,
	i_tAirflowTimeout	:= i_stCfg.tAirflowTimeout);

l_fbHeater(
	i_xEnable		:= l_xHeatRequest AND l_fbFan.o_xRunning,
	i_rSetpoint		:= i_stCfg.rSetpoint,
	i_rTemp			:= l_fbSens.o_rTemp,
	i_xTempValid	:= l_fbSens.o_xDataValid,
	i_xReset		:= i_xReset,
	i_stCfg			:= i_stCfg.stHeater);

l_xDevicesOk := l_fbDoor.IsFaultFree AND l_fbSens.o_xFaultFree AND l_fbHeater.o_xFaultFree AND l_fbFan.o_xFaultFree;

l_tonTrayLost(
	IN	:= (l_xRunning OR (l_eState = EN_DryerState.Hold)) AND o_xHasTray AND NOT i_xTrayPresent,
	PT	:= i_stCfg.tTrayDebounce);



// --- Fault and Hold Entry ---

IF l_eState <> EN_DryerState.Fault THEN
	
	IF NOT l_xCfgValid THEN
		
		o_eFault := EN_StationFault.InvalidCfg;
		
	ELSIF NOT l_xDevicesOk THEN
		
		o_eFault := EN_StationFault.DeviceFault;
		
	ELSIF l_tonTrayLost.Q THEN
		
		o_eFault := EN_StationFault.TrayLost;
		
	END_IF
	
	IF o_eFault <> EN_StationFault.None THEN
		
		l_eState := EN_DryerState.Fault;
		
	ELSIF i_xHold AND l_xRunning THEN
		
		l_eHoldReturn	:= l_eState;
		l_eState		:= EN_DryerState.Hold;
		
	END_IF
	
END_IF



// --- Cycle Steps ---

l_xFanRequest	:= FALSE;
l_xHeatRequest	:= FALSE;

CASE l_eState OF
	
	EN_DryerState.Idle:
		
		IF i_xStart THEN
			
			// Without A Tray Only Make Sure the Door Is Open
			o_xHasTray := i_xTrayPresent;
			
			IF o_xHasTray THEN
				
				l_eState := EN_DryerState.DoorClosing;
				
			ELSE
				
				l_eState := EN_DryerState.DoorOpening;
				
			END_IF
			
		END_IF
		
	EN_DryerState.DoorClosing:
		
		l_fbDoor.Activate();
		
		IF l_fbDoor.IsActive THEN
			
			l_eState := EN_DryerState.Drying;
			
		END_IF
		
	EN_DryerState.Drying:
		
		// The Heater Only Runs With Airflow
		l_fbDoor.Activate();
		l_xFanRequest	:= TRUE;
		l_xHeatRequest	:= TRUE;
		
		IF l_tonStep.ET >= i_stCfg.tDry THEN
			
			l_eState := EN_DryerState.CoolDown;
			
		END_IF
		
	EN_DryerState.CoolDown:
		
		l_fbDoor.Activate();
		l_xFanRequest := TRUE;
		
		IF l_tonStep.ET >= i_stCfg.tCoolDown THEN
			
			l_eState := EN_DryerState.DoorOpening;
			
		END_IF
		
	EN_DryerState.DoorOpening:
		
		l_fbDoor.Deactivate();
		
		IF l_fbDoor.IsInactive THEN
			
			l_eState := EN_DryerState.Done;
			
		END_IF
		
	EN_DryerState.Done:
		
		l_fbDoor.Deactivate();
		
		IF i_xIndexed THEN
			
			o_xHasTray	:= FALSE;
			l_eState	:= EN_DryerState.Idle;
			
		END_IF
		
	EN_DryerState.Hold:
		
		// Step Timer Restarts When the Cycle Resumes
		IF NOT i_xHold THEN
			
			l_eState := l_eHoldReturn;
			
		END_IF
		
	EN_DryerState.Fault:
		
		IF i_xReset AND l_xDevicesOk AND l_xCfgValid THEN
			
			// The Cycle Starts Again From Idle
			o_eFault	:= EN_StationFault.None;
			o_xHasTray	:= FALSE;
			l_eState	:= EN_DryerState.Idle;
			
		END_IF
	
ELSE
	
	// Unknown Step: Stop Safely
	o_eFault	:= EN_StationFault.StepTimeout;
	l_eState	:= EN_DryerState.Fault;
	
END_CASE



// --- Outputs ---

o_xDoorCloseOut	:= l_fbDoor.o_xActivateOut;
o_xDoorOpenOut	:= l_fbDoor.o_xDeactivateOut;
o_xHeaterOut	:= l_fbHeater.o_xHeaterOut;
o_xFanOut		:= l_fbFan.o_xFanOut;
o_eState		:= l_eState;
o_xDone			:= l_eState = EN_DryerState.Done;
o_xBusy			:= l_xRunning OR (l_eState = EN_DryerState.Hold);
o_xDoorOpen		:= l_fbDoor.IsInactive;
o_rTemp			:= l_fbSens.o_rTemp;
o_xFaultFree	:= l_eState <> EN_DryerState.Fault;
o_eDoorFault	:= l_fbDoor.o_eFault;
o_eSensFault	:= l_fbSens.o_eFault;
o_eHeaterFault	:= l_fbHeater.o_eFault;
o_eFanFault		:= l_fbFan.o_eFault;
