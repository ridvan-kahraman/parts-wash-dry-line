(*==============================================================================
	Name		: GVL_IoIn
	Brief		: Physical Inputs of the Line
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Physical Inputs of the Line

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Line Supplies
	g_xEStopOk				: BOOL;	// Emergency Stop Chain Closed (From the Safety Relay)
	g_xAirPressureOk		: BOOL;	// Compressed Air Pressure Switch
	
	// Load Station
	g_xLoadTrayPresent		: BOOL;	// Tray on the Load Station
	g_xLoadConfirm			: BOOL;	// Load Confirm Button
	
	// Wash Chamber
	g_xWashDoorClosed		: BOOL;	// Wash Door Closed Switch
	g_xWashDoorOpen			: BOOL;	// Wash Door Open Switch
	g_xWashTrayPresent		: BOOL;	// Tray In the Wash Chamber
	g_xWashLevelOk			: BOOL;	// Wash Bath Level Above the Pump Suction
	g_xWashPressureOk		: BOOL;	// Wash Spray Pressure Switch
	g_rWashTempMa			: REAL;	// Wash Bath Temperature Signal (mA)
	
	// Rinse Chamber
	g_xRinseDoorClosed		: BOOL;	// Rinse Door Closed Switch
	g_xRinseDoorOpen		: BOOL;	// Rinse Door Open Switch
	g_xRinseTrayPresent		: BOOL;	// Tray In the Rinse Chamber
	g_xRinseLevelOk			: BOOL;	// Rinse Bath Level Above the Pump Suction
	g_xRinsePressureOk		: BOOL;	// Rinse Spray Pressure Switch
	g_rRinseTempMa			: REAL;	// Rinse Bath Temperature Signal (mA)
	
	// Dryer
	g_xDryDoorClosed		: BOOL;	// Dryer Door Closed Switch
	g_xDryDoorOpen			: BOOL;	// Dryer Door Open Switch
	g_xDryTrayPresent		: BOOL;	// Tray In the Dryer
	g_xDryAirflowOk			: BOOL;	// Dryer Airflow Switch
	g_rDryTempMa			: REAL;	// Dryer Air Temperature Signal (mA)
	
	// Unload Station
	g_xUnloadTrayPresent	: BOOL;	// Tray on the Unload Station
	g_xUnloadConfirm		: BOOL;	// Unload Confirm Button
	
	// Transfer
	g_xTransferAtPos		: BOOL;	// Transfer Index Position Sensor
	
END_VAR
