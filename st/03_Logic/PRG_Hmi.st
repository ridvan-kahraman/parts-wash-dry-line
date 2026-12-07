(*==============================================================================
	Name		: PRG_Hmi
	Brief		: Line Status for the HMI and Momentary HMI Commands
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Line Status for the HMI and Momentary HMI Commands

PROGRAM PRG_Hmi

VAR
	
	// Alarm List
	eSlot	: EN_AlarmSlot;	// Alarm List Slot
	
END_VAR


// --- Line Status ---

GVL_Hmi.g_stStatus.eMode			:= PRG_Main.eMode;
GVL_Hmi.g_stStatus.eWashState		:= PRG_Main.fbWash.o_eState;
GVL_Hmi.g_stStatus.eRinseState		:= PRG_Main.fbRinse.o_eState;
GVL_Hmi.g_stStatus.eDryState		:= PRG_Main.fbDry.o_eState;
GVL_Hmi.g_stStatus.eLoadState		:= PRG_Main.fbLoad.o_eState;
GVL_Hmi.g_stStatus.eUnloadState		:= PRG_Main.fbUnload.o_eState;
GVL_Hmi.g_stStatus.eTransferState	:= PRG_Main.fbTransfer.o_eState;
GVL_Hmi.g_stStatus.rWashTemp		:= PRG_Main.fbWash.o_rTemp;
GVL_Hmi.g_stStatus.rRinseTemp		:= PRG_Main.fbRinse.o_rTemp;
GVL_Hmi.g_stStatus.rDryTemp			:= PRG_Main.fbDry.o_rTemp;
GVL_Hmi.g_stStatus.xLoadWait		:= PRG_Main.fbLoad.o_xBusy;
GVL_Hmi.g_stStatus.xUnloadWait		:= PRG_Main.fbUnload.o_xBusy;
GVL_Hmi.g_stStatus.xModeAuto		:= PRG_Main.eMode = EN_LineMode.Auto;
GVL_Hmi.g_stStatus.xModeHold		:= PRG_Main.eMode = EN_LineMode.Hold;
GVL_Hmi.g_stStatus.xModeStopping	:= PRG_Main.eMode = EN_LineMode.Stopping;
GVL_Hmi.g_stStatus.xModeFault		:= PRG_Main.eMode = EN_LineMode.Fault;
GVL_Hmi.g_stStatus.xWashBusy		:= PRG_Main.fbWash.o_xBusy;
GVL_Hmi.g_stStatus.xRinseBusy		:= PRG_Main.fbRinse.o_xBusy;
GVL_Hmi.g_stStatus.xDryBusy			:= PRG_Main.fbDry.o_xBusy;
GVL_Hmi.g_stStatus.xTransferBusy	:= PRG_Main.fbTransfer.o_xBusy;
GVL_Hmi.g_stStatus.xLoadFault		:= NOT PRG_Main.fbLoad.o_xFaultFree;
GVL_Hmi.g_stStatus.xWashFault		:= NOT PRG_Main.fbWash.o_xFaultFree;
GVL_Hmi.g_stStatus.xRinseFault		:= NOT PRG_Main.fbRinse.o_xFaultFree;
GVL_Hmi.g_stStatus.xDryFault		:= NOT PRG_Main.fbDry.o_xFaultFree;
GVL_Hmi.g_stStatus.xUnloadFault		:= NOT PRG_Main.fbUnload.o_xFaultFree;
GVL_Hmi.g_stStatus.xTransferFault	:= NOT PRG_Main.fbTransfer.o_xFaultFree;



// --- Tray Positions ---

GVL_Hmi.g_stStatus.axTray[EN_LinePos.Load]		:= GVL_IoIn.g_xLoadTrayPresent;
GVL_Hmi.g_stStatus.axTray[EN_LinePos.Wash]		:= GVL_IoIn.g_xWashTrayPresent;
GVL_Hmi.g_stStatus.axTray[EN_LinePos.Rinse]		:= GVL_IoIn.g_xRinseTrayPresent;
GVL_Hmi.g_stStatus.axTray[EN_LinePos.Dry]		:= GVL_IoIn.g_xDryTrayPresent;
GVL_Hmi.g_stStatus.axTray[EN_LinePos.Unload]	:= GVL_IoIn.g_xUnloadTrayPresent;



// --- Alarms ---

GVL_Hmi.g_stStatus.usiAlarmCount	:= PRG_Alarms.fbAlarmMgr.o_usiCount;
GVL_Hmi.g_stStatus.xAlarmUnacked	:= PRG_Alarms.fbAlarmMgr.o_xAnyUnacked;
GVL_Hmi.g_stStatus.eFirstAlarm		:= PRG_Alarms.fbAlarmMgr.o_eFirst;

FOR eSlot := EN_AlarmSlot.Slot1 TO EN_AlarmSlot.Slot8 DO
	
	GVL_Hmi.g_stStatus.asAlarmText[eSlot] := FN_AlarmText(PRG_Alarms.fbAlarmMgr.o_aeList[eSlot]);
	
END_FOR



// --- Momentary Commands ---

// Every HMI Command Is A Pulse: PRG_Main Has Read It In This Scan
GVL_Hmi.g_stCmd.xStart			:= FALSE;
GVL_Hmi.g_stCmd.xStop			:= FALSE;
GVL_Hmi.g_stCmd.xHold			:= FALSE;
GVL_Hmi.g_stCmd.xReset			:= FALSE;
GVL_Hmi.g_stCmd.xLoadConfirm	:= FALSE;
GVL_Hmi.g_stCmd.xUnloadConfirm	:= FALSE;
