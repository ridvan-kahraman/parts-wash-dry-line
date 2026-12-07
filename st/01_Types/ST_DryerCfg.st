(*==============================================================================
	Name		: ST_DryerCfg
	Brief		: Configuration of the Dryer
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Configuration of the Dryer

TYPE ST_DryerCfg :
STRUCT
	
	rSetpoint		: REAL;				// Air Temperature Setpoint (degC)
	tDry			: TIME;				// Drying Time
	tCoolDown		: TIME;				// Cool-Down Time With the Fan Only
	tAirflowTimeout	: TIME;				// Timeout for the Airflow Switch After Fan Start
	tTrayDebounce	: TIME;				// Tray Sensor Debounce
	stDoor			: ST_ActuatorCfg;	// Door Configuration
	stTempSens		: ST_TempSensCfg;	// Air Temperature Sensor Configuration
	stHeater		: ST_HeaterCfg;		// Air Heater Configuration
	
END_STRUCT
END_TYPE
