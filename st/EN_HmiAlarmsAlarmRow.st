(*==============================================================================
	Name		: EN_HmiAlarmsAlarmRow
	Brief		: Alarm Rows of Visu_Alarms
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-07
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Alarm Rows of Visu_Alarms

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_HmiAlarmsAlarmRow :
(
	
	EStop					:=	1,	// Alarm Row 1: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.EStop]
	AirPressureLow			:=	2,	// Alarm Row 2: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.AirPressureLow]
	StopTimeout				:=	3,	// Alarm Row 3: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.StopTimeout]
	WashDoorFault			:=	4,	// Alarm Row 4: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashDoorFault]
	WashPumpDryRun			:=	5,	// Alarm Row 5: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashPumpDryRun]
	WashPumpNoPressure		:=	6,	// Alarm Row 6: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashPumpNoPressure]
	WashTempSensFault		:=	7,	// Alarm Row 7: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashTempSensFault]
	WashOverTemp			:=	8,	// Alarm Row 8: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashOverTemp]
	WashHeatUpTimeout		:=	9,	// Alarm Row 9: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashHeatUpTimeout]
	WashStepTimeout			:=	10,	// Alarm Row 10: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashStepTimeout]
	WashTrayLost			:=	11,	// Alarm Row 11: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashTrayLost]
	WashInvalidCfg			:=	12,	// Alarm Row 12: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.WashInvalidCfg]
	RinseDoorFault			:=	13,	// Alarm Row 13: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseDoorFault]
	RinsePumpDryRun			:=	14,	// Alarm Row 14: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinsePumpDryRun]
	RinsePumpNoPressure		:=	15,	// Alarm Row 15: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinsePumpNoPressure]
	RinseTempSensFault		:=	16,	// Alarm Row 16: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseTempSensFault]
	RinseOverTemp			:=	17,	// Alarm Row 17: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseOverTemp]
	RinseHeatUpTimeout		:=	18,	// Alarm Row 18: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseHeatUpTimeout]
	RinseStepTimeout		:=	19,	// Alarm Row 19: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseStepTimeout]
	RinseTrayLost			:=	20,	// Alarm Row 20: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseTrayLost]
	RinseInvalidCfg			:=	21,	// Alarm Row 21: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.RinseInvalidCfg]
	DryDoorFault			:=	22,	// Alarm Row 22: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryDoorFault]
	DryTempSensFault		:=	23,	// Alarm Row 23: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryTempSensFault]
	DryOverTemp				:=	24,	// Alarm Row 24: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryOverTemp]
	DryHeatUpTimeout		:=	25,	// Alarm Row 25: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryHeatUpTimeout]
	DryNoAirflow			:=	26,	// Alarm Row 26: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryNoAirflow]
	DryStepTimeout			:=	27,	// Alarm Row 27: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryStepTimeout]
	DryTrayLost				:=	28,	// Alarm Row 28: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryTrayLost]
	DryInvalidCfg			:=	29,	// Alarm Row 29: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.DryInvalidCfg]
	TransferNotLeft			:=	30,	// Alarm Row 30: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferNotLeft]
	TransferNotIndexed		:=	31,	// Alarm Row 31: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferNotIndexed]
	TransferLostPosition	:=	32,	// Alarm Row 32: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferLostPosition]
	TransferDoorNotSafe		:=	33,	// Alarm Row 33: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.TransferDoorNotSafe]
	LoadTrayLost			:=	34,	// Alarm Row 34: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.LoadTrayLost]
	UnloadTrayUnexpected	:=	35	// Alarm Row 35: PRG_Alarms.fbAlarmMgr.o_axShown[EN_AlarmId.UnloadTrayUnexpected]
	
)USINT;
END_TYPE
