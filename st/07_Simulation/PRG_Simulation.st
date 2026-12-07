(*==============================================================================
	Name		: PRG_Simulation
	Brief		: Process Model of the Line, Simulated Operator and Fault Injection
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Process Model of the Line, Simulated Operator and Fault Injection

PROGRAM PRG_Simulation

VAR
	
	// Process Model
	fbWashDoor			: FB_SimDoor;		// Wash Door
	fbRinseDoor			: FB_SimDoor;		// Rinse Door
	fbDryDoor			: FB_SimDoor;		// Dryer Door
	fbWashBath			: FB_SimThermal;	// Wash Bath
	fbRinseBath			: FB_SimThermal;	// Rinse Bath
	fbDryAir			: FB_SimThermal;	// Dryer Air
	fbTransfer			: FB_SimTransfer;	// Transfer Drive
	tonWashPressure		: TON;				// Wash Pressure Build-Up
	tonRinsePressure	: TON;				// Rinse Pressure Build-Up
	tonDryAirflow		: TON;				// Dryer Airflow Build-Up
	
	// Simulated Operator
	tonLoadConfirm		: TON;				// Load Operator Reaction Time
	tonUnloadConfirm	: TON;				// Unload Operator Reaction Time
	
END_VAR


// --- Simulation Switch ---

// With g_xSimEnable FALSE This Program Writes Nothing (Real Inputs)
IF GVL_Sim.g_xSimEnable THEN
	
	// --- Line Supplies ---
	
	GVL_IoIn.g_xEStopOk			:= NOT GVL_Sim.g_stSimFault.xEStop;
	GVL_IoIn.g_xAirPressureOk	:= NOT GVL_Sim.g_stSimFault.xAirLow;
	
	// --- Doors ---
	
	fbWashDoor(
		i_xCloseOut			:= GVL_IoOut.g_xWashDoorCloseValve,
		i_xOpenOut			:= GVL_IoOut.g_xWashDoorOpenValve,
		i_xClosedStuckOff	:= GVL_Sim.g_stSimFault.xWashDoorStuck);
	
	fbRinseDoor(
		i_xCloseOut			:= GVL_IoOut.g_xRinseDoorCloseValve,
		i_xOpenOut			:= GVL_IoOut.g_xRinseDoorOpenValve,
		i_xClosedStuckOff	:= FALSE);
	
	fbDryDoor(
		i_xCloseOut			:= GVL_IoOut.g_xDryDoorCloseValve,
		i_xOpenOut			:= GVL_IoOut.g_xDryDoorOpenValve,
		i_xClosedStuckOff	:= FALSE);
	
	GVL_IoIn.g_xWashDoorClosed	:= fbWashDoor.o_xClosed;
	GVL_IoIn.g_xWashDoorOpen	:= fbWashDoor.o_xOpen;
	GVL_IoIn.g_xRinseDoorClosed	:= fbRinseDoor.o_xClosed;
	GVL_IoIn.g_xRinseDoorOpen	:= fbRinseDoor.o_xOpen;
	GVL_IoIn.g_xDryDoorClosed	:= fbDryDoor.o_xClosed;
	GVL_IoIn.g_xDryDoorOpen		:= fbDryDoor.o_xOpen;
	
	// --- Baths and Dryer Air ---
	
	fbWashBath(
		i_xHeaterOn		:= GVL_IoOut.g_xWashHeater,
		i_xNoHeat		:= GVL_Sim.g_stSimFault.xWashNoHeat,
		i_xWireBreak	:= FALSE,
		i_rHeatTarget	:= 95.0,
		i_rTauHeat		:= 20.0,
		i_rTauCool		:= 300.0);
	
	fbRinseBath(
		i_xHeaterOn		:= GVL_IoOut.g_xRinseHeater,
		i_xNoHeat		:= FALSE,
		i_xWireBreak	:= GVL_Sim.g_stSimFault.xRinseWireBreak,
		i_rHeatTarget	:= 95.0,
		i_rTauHeat		:= 20.0,
		i_rTauCool		:= 300.0);
	
	fbDryAir(
		i_xHeaterOn		:= GVL_IoOut.g_xDryHeater,
		i_xNoHeat		:= FALSE,
		i_xWireBreak	:= FALSE,
		i_rHeatTarget	:= 120.0,
		i_rTauHeat		:= 8.0,
		i_rTauCool		:= 20.0);
	
	GVL_IoIn.g_rWashTempMa	:= fbWashBath.o_rSignalMa;
	GVL_IoIn.g_rRinseTempMa	:= fbRinseBath.o_rSignalMa;
	GVL_IoIn.g_rDryTempMa	:= fbDryAir.o_rSignalMa;
	
	// --- Pumps and Fan ---
	
	tonWashPressure(
		IN	:= GVL_IoOut.g_xWashPump AND NOT GVL_Sim.g_stSimFault.xWashNoPressure,
		PT	:= T#500MS);
	
	tonRinsePressure(
		IN	:= GVL_IoOut.g_xRinsePump,
		PT	:= T#500MS);
	
	tonDryAirflow(
		IN	:= GVL_IoOut.g_xDryFan AND NOT GVL_Sim.g_stSimFault.xDryNoAirflow,
		PT	:= T#1S);
	
	GVL_IoIn.g_xWashLevelOk		:= TRUE;
	GVL_IoIn.g_xRinseLevelOk	:= NOT GVL_Sim.g_stSimFault.xRinseLowLevel;
	GVL_IoIn.g_xWashPressureOk	:= tonWashPressure.Q;
	GVL_IoIn.g_xRinsePressureOk	:= tonRinsePressure.Q;
	GVL_IoIn.g_xDryAirflowOk	:= tonDryAirflow.Q;
	
	// --- Transfer and Trays ---
	
	fbTransfer(
		i_xMotorOn			:= GVL_IoOut.g_xTransferMotor,
		i_xNoIndexSensor	:= GVL_Sim.g_stSimFault.xNoIndexSensor);
	
	GVL_IoIn.g_xTransferAtPos := fbTransfer.o_xAtPos;
	
	IF fbTransfer.o_xArrived THEN
		
		// Every Tray Moves One Position Forward
		GVL_Sim.g_axSimTray[EN_LinePos.Unload]	:= GVL_Sim.g_axSimTray[EN_LinePos.Dry];
		GVL_Sim.g_axSimTray[EN_LinePos.Dry]		:= GVL_Sim.g_axSimTray[EN_LinePos.Rinse];
		GVL_Sim.g_axSimTray[EN_LinePos.Rinse]	:= GVL_Sim.g_axSimTray[EN_LinePos.Wash];
		GVL_Sim.g_axSimTray[EN_LinePos.Wash]	:= GVL_Sim.g_axSimTray[EN_LinePos.Load];
		GVL_Sim.g_axSimTray[EN_LinePos.Load]	:= FALSE;
		
	END_IF
	
	IF GVL_Sim.g_stSimFault.xWashTrayLost THEN
		
		GVL_Sim.g_axSimTray[EN_LinePos.Wash] := FALSE;
		
	END_IF
	
	// --- Simulated Operator ---
	
	IF GVL_Sim.g_xSimAutoOperator THEN
		
		// Load: Place A Tray, Confirm After the Reaction Time
		IF PRG_Main.fbLoad.o_eState = EN_OperatorState.WaitConfirm THEN
			
			GVL_Sim.g_axSimTray[EN_LinePos.Load] := TRUE;
			
		END_IF
		
		// Unload: Take the Tray Off, Confirm After the Reaction Time
		IF PRG_Main.fbUnload.o_eState = EN_OperatorState.WaitTray THEN
			
			GVL_Sim.g_axSimTray[EN_LinePos.Unload] := FALSE;
			
		END_IF
		
	END_IF
	
	tonLoadConfirm(
		IN	:= GVL_Sim.g_xSimAutoOperator AND (PRG_Main.fbLoad.o_eState = EN_OperatorState.WaitConfirm),
		PT	:= T#1S);
	
	tonUnloadConfirm(
		IN	:= GVL_Sim.g_xSimAutoOperator AND (PRG_Main.fbUnload.o_eState = EN_OperatorState.WaitConfirm),
		PT	:= T#1S);
	
	GVL_IoIn.g_xLoadConfirm		:= tonLoadConfirm.Q;
	GVL_IoIn.g_xUnloadConfirm	:= tonUnloadConfirm.Q;
	
	// --- Tray Sensors ---
	
	GVL_IoIn.g_xLoadTrayPresent		:= GVL_Sim.g_axSimTray[EN_LinePos.Load];
	GVL_IoIn.g_xWashTrayPresent		:= GVL_Sim.g_axSimTray[EN_LinePos.Wash];
	GVL_IoIn.g_xRinseTrayPresent	:= GVL_Sim.g_axSimTray[EN_LinePos.Rinse];
	GVL_IoIn.g_xDryTrayPresent		:= GVL_Sim.g_axSimTray[EN_LinePos.Dry];
	GVL_IoIn.g_xUnloadTrayPresent	:= GVL_Sim.g_axSimTray[EN_LinePos.Unload];
	
END_IF
