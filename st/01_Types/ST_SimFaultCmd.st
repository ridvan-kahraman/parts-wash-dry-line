(*******************************************************************************
* Name		: ST_SimFaultCmd
* Project	: Parts Wash Dry Line
* Brief		: Fault Injection Switches for the Simulation
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Fault Injection Switches for the Simulation

TYPE ST_SimFaultCmd :
STRUCT
	
	xEStop			: BOOL;	// Open the Emergency Stop Chain
	xAirLow			: BOOL;	// Compressed Air Pressure Low
	xWashDoorStuck	: BOOL;	// Wash Door Closed Switch Stuck Off
	xWashNoPressure	: BOOL;	// Wash Spray Pressure Missing
	xWashNoHeat		: BOOL;	// Wash Heater Does Not Heat
	xWashTrayLost	: BOOL;	// Remove the Tray From the Wash Chamber
	xRinseLowLevel	: BOOL;	// Rinse Bath Level Low
	xRinseWireBreak	: BOOL;	// Rinse Temperature Sensor Wire Break
	xDryNoAirflow	: BOOL;	// Dryer Airflow Switch Stays Off
	xNoIndexSensor	: BOOL;	// Transfer Index Sensor Does Not Come Back
	
END_STRUCT
END_TYPE
