(*==============================================================================
	Name		: FB_ChamberStation
	Brief		: Wash or Rinse Chamber: Close Door, Heat, Spray, Drip, Open Door
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Wash or Rinse Chamber: Close Door, Heat, Spray, Drip, Open Door

FUNCTION_BLOCK FB_ChamberStation

VAR_INPUT
	
	i_xStart		: BOOL;				// Start the Cycle From Idle (From PRG_Main)
	i_xIndexed		: BOOL;				// Transfer Done: Leave the Done Step
	i_xHold			: BOOL;				// Pause the Cycle
	i_xHeatEnable	: BOOL;				// Keep the Bath at Temperature
	i_xReset		: BOOL;				// Fault Reset (One Scan)
	i_xDoorClosed	: BOOL;				// Door Closed Switch
	i_xDoorOpen		: BOOL;				// Door Open Switch
	i_xTrayPresent	: BOOL;				// Tray In the Chamber
	i_xLevelOk		: BOOL;				// Bath Level Above the Pump Suction
	i_xPressureOk	: BOOL;				// Spray Pressure Switch
	i_rTempMa		: REAL;				// Bath Temperature Signal (mA)
	i_stCfg			: ST_ChamberCfg;	// Chamber Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xDoorCloseOut	: BOOL;				// Door Valve Coil Close
	o_xDoorOpenOut	: BOOL;				// Door Valve Coil Open
	o_xPumpOut		: BOOL;				// Spray Pump Contactor
	o_xHeaterOut	: BOOL;				// Bath Heater Contactor
	o_eState		: EN_ChamberState;	// Current Step
	o_xDone			: BOOL;				// Cycle Done, Door Open
	o_xBusy			: BOOL;				// Cycle Running or Paused
	o_xDoorOpen		: BOOL;				// Door at the Open End
	o_xHasTray		: BOOL;				// A Tray Is Processed In This Cycle
	o_rTemp			: REAL;				// Bath Temperature (degC)
	o_xFaultFree	: BOOL := TRUE;		// Station Not In Fault
	o_eFault		: EN_StationFault;	// Station Fault Code
	o_eDoorFault	: EN_ActuatorFault;	// Door Fault Code
	o_ePumpFault	: EN_PumpFault;		// Pump Fault Code
	o_eSensFault	: EN_TempSensFault;	// Temperature Sensor Fault Code
	o_eHeaterFault	: EN_HeaterFault;	// Heater Fault Code
	
END_VAR

VAR
	
	l_fbDoor		: FB_TwoEndActuator;	// Chamber Door
	l_fbPump		: FB_SprayPump;			// Spray Pump
	l_fbSens		: FB_TempSensor;		// Bath Temperature Sensor
	l_fbHeater		: FB_HysteresisHeater;	// Bath Heater
	l_eState		: EN_ChamberState;		// Current Step
	l_eLastState	: EN_ChamberState;		// Step of the Last Scan
	l_eHoldReturn	: EN_ChamberState;		// Step to Resume After Hold
	l_tonStep		: TON;					// Step Timer, Restarts on Every Step Change
	l_tonTrayLost	: TON;					// Tray Lost Debounce
	l_xCfgValid		: BOOL;					// Configuration Valid
	l_xDevicesOk	: BOOL;					// No Device Fault
	l_xRunning		: BOOL;					// Step Between Door Closing and Door Opening
	l_xPumpRun		: BOOL;					// Spray Pump Request
	
END_VAR

VAR CONSTANT
	
	c_tStepMax	: TIME := T#24H;	// Step Timer Preset (Only the Elapsed Time Is Used)
	
END_VAR


// --- Step Timer and Step Groups ---

l_xCfgValid := FN_ValChamberCfg(
	i_stCfg	:= i_stCfg);

l_tonStep(
	IN	:= l_eState = l_eLastState,
	PT	:= c_tStepMax);

l_eLastState := l_eState;

CASE l_eState OF
	
	EN_ChamberState.DoorClosing..EN_ChamberState.DoorOpening:	// Door Closing to Door Opening
		
		l_xRunning := TRUE;
	
ELSE
	
	l_xRunning := FALSE;
	
END_CASE



// --- Devices ---

IF i_xReset AND (l_eState = EN_ChamberState.Fault) THEN
	
	l_fbDoor.Reset();
	
END_IF

l_fbDoor(
	i_xEnable		:= (l_eState <> EN_ChamberState.Hold) AND (l_eState <> EN_ChamberState.Fault),
	i_xActiveEnd	:= i_xDoorClosed,
	i_xInactiveEnd	:= i_xDoorOpen,
	i_stCfg			:= i_stCfg.stDoor);

l_fbSens(
	i_rSignalMa	:= i_rTempMa,
	i_xReset	:= i_xReset,
	i_stCfg		:= i_stCfg.stTempSens);

l_fbHeater(
	i_xEnable		:= i_xHeatEnable AND (l_eState <> EN_ChamberState.Fault),
	i_rSetpoint		:= i_stCfg.rSetpoint,
	i_rTemp			:= l_fbSens.o_rTemp,
	i_xTempValid	:= l_fbSens.o_xDataValid,
	i_xReset		:= i_xReset,
	i_stCfg			:= i_stCfg.stHeater);

l_fbPump(
	i_xRun			:= l_xPumpRun,
	i_xLevelOk		:= i_xLevelOk,
	i_xPressureOk	:= i_xPressureOk,
	i_xReset		:= i_xReset,
	i_stCfg			:= i_stCfg.stPump);

l_xDevicesOk := l_fbDoor.IsFaultFree AND l_fbPump.o_xFaultFree AND l_fbSens.o_xFaultFree AND l_fbHeater.o_xFaultFree;

l_tonTrayLost(
	IN	:= (l_xRunning OR (l_eState = EN_ChamberState.Hold)) AND o_xHasTray AND NOT i_xTrayPresent,
	PT	:= i_stCfg.tTrayDebounce);



// --- Fault and Hold Entry ---

IF l_eState <> EN_ChamberState.Fault THEN
	
	IF NOT l_xCfgValid THEN
		
		o_eFault := EN_StationFault.InvalidCfg;
		
	ELSIF NOT l_xDevicesOk THEN
		
		o_eFault := EN_StationFault.DeviceFault;
		
	ELSIF l_tonTrayLost.Q THEN
		
		o_eFault := EN_StationFault.TrayLost;
		
	END_IF
	
	IF o_eFault <> EN_StationFault.None THEN
		
		l_eState := EN_ChamberState.Fault;
		
	ELSIF i_xHold AND l_xRunning THEN
		
		l_eHoldReturn	:= l_eState;
		l_eState		:= EN_ChamberState.Hold;
		
	END_IF
	
END_IF



// --- Cycle Steps ---

l_xPumpRun := FALSE;

CASE l_eState OF
	
	EN_ChamberState.Idle:
		
		IF i_xStart THEN
			
			// Without A Tray Only Make Sure the Door Is Open
			o_xHasTray := i_xTrayPresent;
			
			IF o_xHasTray THEN
				
				l_eState := EN_ChamberState.DoorClosing;
				
			ELSE
				
				l_eState := EN_ChamberState.DoorOpening;
				
			END_IF
			
		END_IF
		
	EN_ChamberState.DoorClosing:
		
		l_fbDoor.Activate();
		
		IF l_fbDoor.IsActive THEN
			
			l_eState := EN_ChamberState.HeatWait;
			
		END_IF
		
	EN_ChamberState.HeatWait:
		
		l_fbDoor.Activate();
		
		IF l_fbHeater.o_xAtTemp THEN
			
			l_eState := EN_ChamberState.Spraying;
			
		ELSIF l_tonStep.ET >= i_stCfg.tHeatWaitTimeout THEN
			
			o_eFault	:= EN_StationFault.StepTimeout;
			l_eState	:= EN_ChamberState.Fault;
			
		END_IF
		
	EN_ChamberState.Spraying:
		
		l_fbDoor.Activate();
		l_xPumpRun := TRUE;
		
		IF l_tonStep.ET >= i_stCfg.tSpray THEN
			
			l_xPumpRun	:= FALSE;
			l_eState	:= EN_ChamberState.Dripping;
			
		END_IF
		
	EN_ChamberState.Dripping:
		
		l_fbDoor.Activate();
		
		IF l_tonStep.ET >= i_stCfg.tDrip THEN
			
			l_eState := EN_ChamberState.DoorOpening;
			
		END_IF
		
	EN_ChamberState.DoorOpening:
		
		l_fbDoor.Deactivate();
		
		IF l_fbDoor.IsInactive THEN
			
			l_eState := EN_ChamberState.Done;
			
		END_IF
		
	EN_ChamberState.Done:
		
		l_fbDoor.Deactivate();
		
		IF i_xIndexed THEN
			
			o_xHasTray	:= FALSE;
			l_eState	:= EN_ChamberState.Idle;
			
		END_IF
		
	EN_ChamberState.Hold:
		
		// Step Timer Restarts When the Cycle Resumes
		IF NOT i_xHold THEN
			
			l_eState := l_eHoldReturn;
			
		END_IF
		
	EN_ChamberState.Fault:
		
		IF i_xReset AND l_xDevicesOk AND l_xCfgValid THEN
			
			// The Cycle Starts Again From Idle
			o_eFault	:= EN_StationFault.None;
			o_xHasTray	:= FALSE;
			l_eState	:= EN_ChamberState.Idle;
			
		END_IF
	
ELSE
	
	// Unknown Step: Stop Safely
	o_eFault	:= EN_StationFault.StepTimeout;
	l_eState	:= EN_ChamberState.Fault;
	
END_CASE



// --- Outputs ---

o_xDoorCloseOut	:= l_fbDoor.o_xActivateOut;
o_xDoorOpenOut	:= l_fbDoor.o_xDeactivateOut;
o_xPumpOut		:= l_fbPump.o_xMotorOut;
o_xHeaterOut	:= l_fbHeater.o_xHeaterOut;
o_eState		:= l_eState;
o_xDone			:= l_eState = EN_ChamberState.Done;
o_xBusy			:= l_xRunning OR (l_eState = EN_ChamberState.Hold);
o_xDoorOpen		:= l_fbDoor.IsInactive;
o_rTemp			:= l_fbSens.o_rTemp;
o_xFaultFree	:= l_eState <> EN_ChamberState.Fault;
o_eDoorFault	:= l_fbDoor.o_eFault;
o_ePumpFault	:= l_fbPump.o_eFault;
o_eSensFault	:= l_fbSens.o_eFault;
o_eHeaterFault	:= l_fbHeater.o_eFault;
