(*==============================================================================
	Name		: GVL_IoOut
	Brief		: Physical Outputs of the Line
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Physical Outputs of the Line

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Wash Chamber
	g_xWashDoorCloseValve	: BOOL;	// Wash Door Valve Coil Close
	g_xWashDoorOpenValve	: BOOL;	// Wash Door Valve Coil Open
	g_xWashPump				: BOOL;	// Wash Spray Pump Contactor
	g_xWashHeater			: BOOL;	// Wash Bath Heater Contactor
	
	// Rinse Chamber
	g_xRinseDoorCloseValve	: BOOL;	// Rinse Door Valve Coil Close
	g_xRinseDoorOpenValve	: BOOL;	// Rinse Door Valve Coil Open
	g_xRinsePump			: BOOL;	// Rinse Spray Pump Contactor
	g_xRinseHeater			: BOOL;	// Rinse Bath Heater Contactor
	
	// Dryer
	g_xDryDoorCloseValve	: BOOL;	// Dryer Door Valve Coil Close
	g_xDryDoorOpenValve		: BOOL;	// Dryer Door Valve Coil Open
	g_xDryHeater			: BOOL;	// Dryer Air Heater Contactor
	g_xDryFan				: BOOL;	// Dryer Fan Contactor
	
	// Transfer and Operator Stations
	g_xTransferMotor		: BOOL;	// Transfer Drive Contactor
	g_xLoadLamp				: BOOL;	// Load Station Operator Lamp
	g_xUnloadLamp			: BOOL;	// Unload Station Operator Lamp
	
	// Stack Light
	g_xLampGreen			: BOOL;	// Green: Automatic Cycle Running
	g_xLampAmber			: BOOL;	// Amber: Hold, Stopping or Operator Action Needed
	g_xLampRed				: BOOL;	// Red: Line Fault (Flashing While Not Acknowledged)
	
END_VAR
