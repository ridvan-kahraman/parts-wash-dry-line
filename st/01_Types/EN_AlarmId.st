(*==============================================================================
	Name		: EN_AlarmId
	Brief		: Alarm Identifiers Grouped by Line Area
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Alarm Identifiers Grouped by Line Area

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_AlarmId :
(
	
	None					:=	0,	// No Alarm
	EStop					:=	1,	// Emergency Stop Chain Open
	AirPressureLow			:=	2,	// Compressed Air Pressure Low
	StopTimeout				:=	3,	// Cycle Stop Not Finished In Time
	WashDoorFault			:=	10,	// Wash Door Fault
	WashPumpDryRun			:=	11,	// Wash Bath Level Too Low
	WashPumpNoPressure		:=	12,	// Wash Spray Pressure Missing
	WashTempSensFault		:=	13,	// Wash Temperature Sensor Fault
	WashOverTemp			:=	14,	// Wash Bath Over-Temperature
	WashHeatUpTimeout		:=	15,	// Wash Bath Heat-Up Timeout
	WashStepTimeout			:=	16,	// Wash Step Timeout
	WashTrayLost			:=	17,	// Wash Tray Lost
	WashInvalidCfg			:=	18,	// Wash Configuration Not Valid
	RinseDoorFault			:=	20,	// Rinse Door Fault
	RinsePumpDryRun			:=	21,	// Rinse Bath Level Too Low
	RinsePumpNoPressure		:=	22,	// Rinse Spray Pressure Missing
	RinseTempSensFault		:=	23,	// Rinse Temperature Sensor Fault
	RinseOverTemp			:=	24,	// Rinse Bath Over-Temperature
	RinseHeatUpTimeout		:=	25,	// Rinse Bath Heat-Up Timeout
	RinseStepTimeout		:=	26,	// Rinse Step Timeout
	RinseTrayLost			:=	27,	// Rinse Tray Lost
	RinseInvalidCfg			:=	28,	// Rinse Configuration Not Valid
	DryDoorFault			:=	30,	// Dryer Door Fault
	DryTempSensFault		:=	31,	// Dryer Temperature Sensor Fault
	DryOverTemp				:=	32,	// Dryer Over-Temperature
	DryHeatUpTimeout		:=	33,	// Dryer Heat-Up Timeout
	DryNoAirflow			:=	34,	// Dryer Airflow Missing
	DryStepTimeout			:=	35,	// Dryer Step Timeout
	DryTrayLost				:=	36,	// Dryer Tray Lost
	DryInvalidCfg			:=	37,	// Dryer Configuration Not Valid
	TransferNotLeft			:=	40,	// Transfer Did Not Leave the Index Position
	TransferNotIndexed		:=	41,	// Transfer Did Not Reach the Next Position
	TransferLostPosition	:=	42,	// Transfer Lost the Index Position
	TransferDoorNotSafe		:=	43,	// Chamber Door Not Open During Transfer
	LoadTrayLost			:=	50,	// Loaded Tray Gone Before Index
	UnloadTrayUnexpected	:=	60	// Tray on the Emptied Unload Station
	
)USINT;
END_TYPE
