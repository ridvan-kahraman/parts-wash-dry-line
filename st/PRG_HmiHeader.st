(*==============================================================================
	Name		: PRG_HmiHeader
	Brief		: Machine State and Alarm Counters for the HMI Pages
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-07
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Machine State and Alarm Counters for the HMI Pages

PROGRAM PRG_HmiHeader

VAR
	
	// Machine State
	iMachine		: INT;	// Shown Machine State (0 Idle, Then One Per State In Order)
	
	// Alarm Counters
	iActiveMessages	: INT;	// Active Messages
	iActiveWarnings	: INT;	// Active Warnings
	iActiveFaults	: INT;	// Active Faults
	
END_VAR


// --- Machine State ---

IF GVL_Hmi.g_stStatus.xModeFault THEN
	
	iMachine := INT#1;
	
ELSIF GVL_Hmi.g_stStatus.xModeHold THEN
	
	iMachine := INT#2;
	
ELSIF GVL_Hmi.g_stStatus.xModeStopping THEN
	
	iMachine := INT#3;
	
ELSIF GVL_Hmi.g_stStatus.xModeAuto THEN
	
	iMachine := INT#4;
	
ELSE
	
	iMachine := INT#0;
	
END_IF



// --- Alarm Counters ---

iActiveMessages := INT#0;

iActiveWarnings := BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.StopTimeout]);

iActiveFaults :=	BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.EStop])					+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.AirPressureLow])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashDoorFault])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashPumpDryRun])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashPumpNoPressure])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashTempSensFault])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashOverTemp])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashHeatUpTimeout])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashStepTimeout])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashTrayLost])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashInvalidCfg])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseDoorFault])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinsePumpDryRun])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinsePumpNoPressure])	+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseTempSensFault])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseOverTemp])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseHeatUpTimeout])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseStepTimeout])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseTrayLost])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseInvalidCfg])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryDoorFault])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryTempSensFault])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryOverTemp])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryHeatUpTimeout])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryNoAirflow])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryStepTimeout])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryTrayLost])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryInvalidCfg])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferNotLeft])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferNotIndexed])		+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferLostPosition])	+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferDoorNotSafe])	+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.LoadTrayLost])			+
					BOOL_TO_INT(PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.UnloadTrayUnexpected]);
