(*==============================================================================
	Name		: ST_ChamberCfg
	Brief		: Configuration of A Wash or Rinse Chamber
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Configuration of A Wash or Rinse Chamber

TYPE ST_ChamberCfg :
STRUCT
	
	rSetpoint			: REAL;				// Bath Temperature Setpoint (degC)
	tSpray				: TIME;				// Spray Time
	tDrip				: TIME;				// Drip Time Before the Door Opens
	tHeatWaitTimeout	: TIME;				// Max Wait for Bath Temperature In the Cycle
	tTrayDebounce		: TIME;				// Tray Sensor Debounce
	stDoor				: ST_ActuatorCfg;	// Door Configuration
	stPump				: ST_PumpCfg;		// Spray Pump Configuration
	stTempSens			: ST_TempSensCfg;	// Bath Temperature Sensor Configuration
	stHeater			: ST_HeaterCfg;		// Bath Heater Configuration
	
END_STRUCT
END_TYPE
