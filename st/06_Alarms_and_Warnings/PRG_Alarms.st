(*==============================================================================
	Name		: PRG_Alarms
	Brief		: Collect the Alarm Conditions of the Line
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Collect the Alarm Conditions of the Line

PROGRAM PRG_Alarms

VAR
	
	// Alarm List
	fbAlarmMgr	: FB_AlarmManager;	// Alarm List
	
END_VAR


// --- Line Alarms ---

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.EStop,
	i_xCondition	:= NOT GVL_IoIn.g_xEStopOk);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.AirPressureLow,
	i_xCondition	:= NOT GVL_IoIn.g_xAirPressureOk);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.StopTimeout,
	i_xCondition	:= PRG_Main.xStopTimeout);



// --- Wash Chamber Alarms ---

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashDoorFault,
	i_xCondition	:= PRG_Main.fbWash.o_eDoorFault <> EN_ActuatorFault.None);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashPumpDryRun,
	i_xCondition	:= PRG_Main.fbWash.o_ePumpFault = EN_PumpFault.DryRun);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashPumpNoPressure,
	i_xCondition	:= PRG_Main.fbWash.o_ePumpFault = EN_PumpFault.NoPressure);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashTempSensFault,
	i_xCondition	:= PRG_Main.fbWash.o_eSensFault <> EN_TempSensFault.None);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashOverTemp,
	i_xCondition	:= PRG_Main.fbWash.o_eHeaterFault = EN_HeaterFault.OverTemp);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashHeatUpTimeout,
	i_xCondition	:= PRG_Main.fbWash.o_eHeaterFault = EN_HeaterFault.HeatUpTimeout);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashStepTimeout,
	i_xCondition	:= PRG_Main.fbWash.o_eFault = EN_StationFault.StepTimeout);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashTrayLost,
	i_xCondition	:= PRG_Main.fbWash.o_eFault = EN_StationFault.TrayLost);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.WashInvalidCfg,
	i_xCondition	:= PRG_Main.fbWash.o_eFault = EN_StationFault.InvalidCfg);



// --- Rinse Chamber Alarms ---

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseDoorFault,
	i_xCondition	:= PRG_Main.fbRinse.o_eDoorFault <> EN_ActuatorFault.None);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinsePumpDryRun,
	i_xCondition	:= PRG_Main.fbRinse.o_ePumpFault = EN_PumpFault.DryRun);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinsePumpNoPressure,
	i_xCondition	:= PRG_Main.fbRinse.o_ePumpFault = EN_PumpFault.NoPressure);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseTempSensFault,
	i_xCondition	:= PRG_Main.fbRinse.o_eSensFault <> EN_TempSensFault.None);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseOverTemp,
	i_xCondition	:= PRG_Main.fbRinse.o_eHeaterFault = EN_HeaterFault.OverTemp);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseHeatUpTimeout,
	i_xCondition	:= PRG_Main.fbRinse.o_eHeaterFault = EN_HeaterFault.HeatUpTimeout);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseStepTimeout,
	i_xCondition	:= PRG_Main.fbRinse.o_eFault = EN_StationFault.StepTimeout);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseTrayLost,
	i_xCondition	:= PRG_Main.fbRinse.o_eFault = EN_StationFault.TrayLost);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.RinseInvalidCfg,
	i_xCondition	:= PRG_Main.fbRinse.o_eFault = EN_StationFault.InvalidCfg);



// --- Dryer Alarms ---

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryDoorFault,
	i_xCondition	:= PRG_Main.fbDry.o_eDoorFault <> EN_ActuatorFault.None);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryTempSensFault,
	i_xCondition	:= PRG_Main.fbDry.o_eSensFault <> EN_TempSensFault.None);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryOverTemp,
	i_xCondition	:= PRG_Main.fbDry.o_eHeaterFault = EN_HeaterFault.OverTemp);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryHeatUpTimeout,
	i_xCondition	:= PRG_Main.fbDry.o_eHeaterFault = EN_HeaterFault.HeatUpTimeout);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryNoAirflow,
	i_xCondition	:= PRG_Main.fbDry.o_eFanFault = EN_FanFault.NoAirflow);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryStepTimeout,
	i_xCondition	:= PRG_Main.fbDry.o_eFault = EN_StationFault.StepTimeout);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryTrayLost,
	i_xCondition	:= PRG_Main.fbDry.o_eFault = EN_StationFault.TrayLost);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.DryInvalidCfg,
	i_xCondition	:= PRG_Main.fbDry.o_eFault = EN_StationFault.InvalidCfg);



// --- Transfer Alarms ---

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.TransferNotLeft,
	i_xCondition	:= PRG_Main.fbTransfer.o_eDriveFault = EN_ActuatorFault.NotLeft);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.TransferNotIndexed,
	i_xCondition	:= PRG_Main.fbTransfer.o_eDriveFault = EN_ActuatorFault.NotIndexed);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.TransferLostPosition,
	i_xCondition	:= PRG_Main.fbTransfer.o_eDriveFault = EN_ActuatorFault.LostPosition);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.TransferDoorNotSafe,
	i_xCondition	:= PRG_Main.fbTransfer.o_eFault = EN_StationFault.DoorNotSafe);



// --- Operator Stations Alarms ---

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.LoadTrayLost,
	i_xCondition	:= PRG_Main.fbLoad.o_eFault = EN_StationFault.TrayLost);

fbAlarmMgr.Set(
	i_eId			:= EN_AlarmId.UnloadTrayUnexpected,
	i_xCondition	:= PRG_Main.fbUnload.o_eFault = EN_StationFault.TrayUnexpected);



// --- Evaluate and Acknowledge ---

fbAlarmMgr(
	i_xAck	:= PRG_Main.xReset);
