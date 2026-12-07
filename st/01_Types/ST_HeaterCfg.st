(*==============================================================================
	Name		: ST_HeaterCfg
	Brief		: Configuration of A Hysteresis Heater
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Configuration of A Hysteresis Heater

TYPE ST_HeaterCfg :
STRUCT
	
	rHysteresis		: REAL;	// Heater Starts Below Setpoint Minus This Value (degC)
	rOverTemp		: REAL;	// Over-Temperature Trip Limit (degC)
	tHeatUpTimeout	: TIME;	// Timeout to Reach the Setpoint After Enable
	
END_STRUCT
END_TYPE
