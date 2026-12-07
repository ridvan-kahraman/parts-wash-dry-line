(*==============================================================================
	Name		: PRG_Main
	Brief		: Line Coordinator: Line Mode, Station Handshake and Outputs
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Line Coordinator: Line Mode, Station Handshake and Outputs

PROGRAM PRG_Main

VAR
	
	// Stations
	fbLoad			: FB_OperatorStation;	// Load Station
	fbWash			: FB_ChamberStation;	// Wash Chamber
	fbRinse			: FB_ChamberStation;	// Rinse Chamber
	fbDry			: FB_DryerStation;		// Dryer
	fbUnload		: FB_OperatorStation;	// Unload Station
	fbTransfer		: FB_TransferStation;	// Tray Transfer
	
	// Line Mode
	eMode			: EN_LineMode;			// Line Mode
	rtStart			: R_TRIG;				// Start Command Edge
	rtStop			: R_TRIG;				// Stop Command Edge
	rtHold			: R_TRIG;				// Hold Command Edge
	rtReset			: R_TRIG;				// Reset Command Edge
	tonStopping		: TON;					// Cycle Stop Timeout
	xReset			: BOOL;					// Fault Reset and Alarm Acknowledge (One Scan)
	xResetReq		: BOOL;					// Reset Given In Fault, Checked In the Next Scan
	xStopTimeout	: BOOL;					// Cycle Stop Not Finished In Time (Latched)
	
	// Line Conditions
	xLineOk			: BOOL;					// Emergency Stop Chain and Air Pressure OK
	xAllFaultFree	: BOOL;					// No Station In Fault
	xAllDone		: BOOL;					// Every Station Ready for the Index
	xAnyBusy		: BOOL;					// A Chamber, the Dryer or the Transfer Is Running
	xDoorsOpen		: BOOL;					// Every Chamber Door at the Open End
	
	// Station Commands
	xStationStart	: BOOL;					// Idle Stations May Start Their Cycle
	xHold			: BOOL;					// Running Cycles Pause
	xHeatEnable		: BOOL;					// Bath Heaters Keep the Temperature
	
	// Stack Light
	tonBlink		: TON;					// Flash Timer
	xBlink			: BOOL;					// Flash Signal (1 Hz)
	
END_VAR


// --- Operator Commands ---

rtStart(
	CLK	:= GVL_Hmi.g_stCmd.xStart);

rtStop(
	CLK	:= GVL_Hmi.g_stCmd.xStop);

rtHold(
	CLK	:= GVL_Hmi.g_stCmd.xHold);

rtReset(
	CLK	:= GVL_Hmi.g_stCmd.xReset);

xReset := rtReset.Q;

IF xReset THEN
	
	xStopTimeout := FALSE;
	
END_IF



// --- Line Conditions ---

xLineOk			:= GVL_IoIn.g_xEStopOk AND GVL_IoIn.g_xAirPressureOk;
xAllFaultFree	:= fbLoad.o_xFaultFree AND fbWash.o_xFaultFree AND fbRinse.o_xFaultFree AND fbDry.o_xFaultFree AND fbUnload.o_xFaultFree AND fbTransfer.o_xFaultFree AND NOT xStopTimeout;
xAllDone		:= fbLoad.o_xDone AND fbWash.o_xDone AND fbRinse.o_xDone AND fbDry.o_xDone AND fbUnload.o_xDone;
xAnyBusy		:= fbWash.o_xBusy OR fbRinse.o_xBusy OR fbDry.o_xBusy OR fbTransfer.o_xBusy;
xDoorsOpen		:= fbWash.o_xDoorOpen AND fbRinse.o_xDoorOpen AND fbDry.o_xDoorOpen;



// --- Line Mode ---

tonStopping(
	IN	:= eMode = EN_LineMode.Stopping,
	PT	:= GVL_LineCfgDflt.c_tStopTimeout);

IF tonStopping.Q THEN
	
	xStopTimeout := TRUE;
	
END_IF

IF (eMode <> EN_LineMode.Fault) AND NOT (xLineOk AND xAllFaultFree) THEN
	
	eMode := EN_LineMode.Fault;
	
END_IF

CASE eMode OF
	
	EN_LineMode.Stopped:
		
		IF rtStart.Q THEN
			
			eMode := EN_LineMode.Auto;
			
		END_IF
		
	EN_LineMode.Auto:
		
		IF rtStop.Q THEN
			
			eMode := EN_LineMode.Stopping;
			
		ELSIF rtHold.Q THEN
			
			eMode := EN_LineMode.Hold;
			
		END_IF
		
	EN_LineMode.Hold:
		
		IF rtStart.Q THEN
			
			eMode := EN_LineMode.Auto;
			
		ELSIF rtStop.Q THEN
			
			eMode := EN_LineMode.Stopping;
			
		END_IF
		
	EN_LineMode.Stopping:
		
		// Running Cycles Finish, No New Cycle and No New Index Starts
		IF NOT xAnyBusy THEN
			
			eMode := EN_LineMode.Stopped;
			
		END_IF
		
	EN_LineMode.Fault:
		
		// The Stations Clear Their Faults In the Reset Scan, the Line Checks Them One Scan Later
		IF xResetReq AND xLineOk AND xAllFaultFree THEN
			
			eMode := EN_LineMode.Stopped;
			
		END_IF
	
ELSE
	
	eMode := EN_LineMode.Fault;
	
END_CASE

xResetReq := xReset AND (eMode = EN_LineMode.Fault);



// --- Station Commands ---

xHold			:= NOT ((eMode = EN_LineMode.Auto) OR (eMode = EN_LineMode.Stopping));
xStationStart	:= (eMode = EN_LineMode.Auto) AND (fbTransfer.o_eState = EN_TransferState.Idle);
xHeatEnable		:= (eMode = EN_LineMode.Auto) OR (eMode = EN_LineMode.Hold) OR (eMode = EN_LineMode.Stopping);



// --- Stations ---

fbLoad(
	i_xStart			:= xStationStart,
	i_xIndexed			:= fbTransfer.o_xDone,
	i_xTransferActive	:= fbTransfer.o_xBusy,
	i_xConfirm			:= GVL_IoIn.g_xLoadConfirm OR GVL_Hmi.g_stCmd.xLoadConfirm,
	i_xTrayPresent		:= GVL_IoIn.g_xLoadTrayPresent,
	i_xReset			:= xReset,
	i_stCfg				:= GVL_LineCfgDflt.c_stLoadCfg);

fbWash(
	i_xStart		:= xStationStart,
	i_xIndexed		:= fbTransfer.o_xDone,
	i_xHold			:= xHold,
	i_xHeatEnable	:= xHeatEnable,
	i_xReset		:= xReset,
	i_xDoorClosed	:= GVL_IoIn.g_xWashDoorClosed,
	i_xDoorOpen		:= GVL_IoIn.g_xWashDoorOpen,
	i_xTrayPresent	:= GVL_IoIn.g_xWashTrayPresent,
	i_xLevelOk		:= GVL_IoIn.g_xWashLevelOk,
	i_xPressureOk	:= GVL_IoIn.g_xWashPressureOk,
	i_rTempMa		:= GVL_IoIn.g_rWashTempMa,
	i_stCfg			:= GVL_LineCfgDflt.c_stWashCfg);

fbRinse(
	i_xStart		:= xStationStart,
	i_xIndexed		:= fbTransfer.o_xDone,
	i_xHold			:= xHold,
	i_xHeatEnable	:= xHeatEnable,
	i_xReset		:= xReset,
	i_xDoorClosed	:= GVL_IoIn.g_xRinseDoorClosed,
	i_xDoorOpen		:= GVL_IoIn.g_xRinseDoorOpen,
	i_xTrayPresent	:= GVL_IoIn.g_xRinseTrayPresent,
	i_xLevelOk		:= GVL_IoIn.g_xRinseLevelOk,
	i_xPressureOk	:= GVL_IoIn.g_xRinsePressureOk,
	i_rTempMa		:= GVL_IoIn.g_rRinseTempMa,
	i_stCfg			:= GVL_LineCfgDflt.c_stRinseCfg);

fbDry(
	i_xStart		:= xStationStart,
	i_xIndexed		:= fbTransfer.o_xDone,
	i_xHold			:= xHold,
	i_xReset		:= xReset,
	i_xDoorClosed	:= GVL_IoIn.g_xDryDoorClosed,
	i_xDoorOpen		:= GVL_IoIn.g_xDryDoorOpen,
	i_xTrayPresent	:= GVL_IoIn.g_xDryTrayPresent,
	i_xAirflowOk	:= GVL_IoIn.g_xDryAirflowOk,
	i_rTempMa		:= GVL_IoIn.g_rDryTempMa,
	i_stCfg			:= GVL_LineCfgDflt.c_stDryCfg);

fbUnload(
	i_xStart			:= xStationStart,
	i_xIndexed			:= fbTransfer.o_xDone,
	i_xTransferActive	:= fbTransfer.o_xBusy,
	i_xConfirm			:= GVL_IoIn.g_xUnloadConfirm OR GVL_Hmi.g_stCmd.xUnloadConfirm,
	i_xTrayPresent		:= GVL_IoIn.g_xUnloadTrayPresent,
	i_xReset			:= xReset,
	i_stCfg				:= GVL_LineCfgDflt.c_stUnloadCfg);

fbTransfer(
	i_xStart		:= (eMode = EN_LineMode.Auto) AND xAllDone,
	i_xRelease		:= NOT xAllDone,
	i_xHold			:= xHold,
	i_xDoorsOpen	:= xDoorsOpen,
	i_xAtPosition	:= GVL_IoIn.g_xTransferAtPos,
	i_xReset		:= xReset,
	i_stCfg			:= GVL_LineCfgDflt.c_stTransferCfg);



// --- Outputs ---

GVL_IoOut.g_xWashDoorCloseValve		:= fbWash.o_xDoorCloseOut;
GVL_IoOut.g_xWashDoorOpenValve		:= fbWash.o_xDoorOpenOut;
GVL_IoOut.g_xWashPump				:= fbWash.o_xPumpOut;
GVL_IoOut.g_xWashHeater				:= fbWash.o_xHeaterOut;
GVL_IoOut.g_xRinseDoorCloseValve	:= fbRinse.o_xDoorCloseOut;
GVL_IoOut.g_xRinseDoorOpenValve		:= fbRinse.o_xDoorOpenOut;
GVL_IoOut.g_xRinsePump				:= fbRinse.o_xPumpOut;
GVL_IoOut.g_xRinseHeater			:= fbRinse.o_xHeaterOut;
GVL_IoOut.g_xDryDoorCloseValve		:= fbDry.o_xDoorCloseOut;
GVL_IoOut.g_xDryDoorOpenValve		:= fbDry.o_xDoorOpenOut;
GVL_IoOut.g_xDryHeater				:= fbDry.o_xHeaterOut;
GVL_IoOut.g_xDryFan					:= fbDry.o_xFanOut;
GVL_IoOut.g_xTransferMotor			:= fbTransfer.o_xMotorOut;
GVL_IoOut.g_xLoadLamp				:= fbLoad.o_xLampOut;
GVL_IoOut.g_xUnloadLamp				:= fbUnload.o_xLampOut;



// --- Stack Light ---

tonBlink(
	IN	:= NOT tonBlink.Q,
	PT	:= T#500MS);

IF tonBlink.Q THEN
	
	xBlink := NOT xBlink;
	
END_IF

GVL_IoOut.g_xLampGreen	:= eMode = EN_LineMode.Auto;
GVL_IoOut.g_xLampAmber	:= (eMode = EN_LineMode.Hold) OR (eMode = EN_LineMode.Stopping) OR fbLoad.o_xLampOut OR fbUnload.o_xLampOut;
GVL_IoOut.g_xLampRed	:= (eMode = EN_LineMode.Fault) AND (xBlink OR NOT PRG_Alarms.fbAlarmMgr.o_xAnyUnacked);
