(*==============================================================================
	Name		: ST_TempSensCfg
	Brief		: Configuration of A 4-20 mA Temperature Sensor
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Configuration of A 4-20 mA Temperature Sensor

TYPE ST_TempSensCfg :
STRUCT
	
	rMaMin			: REAL;	// Signal at Range Start (mA)
	rMaMax			: REAL;	// Signal at Range End (mA)
	rTempMin		: REAL;	// Temperature at Range Start (degC)
	rTempMax		: REAL;	// Temperature at Range End (degC)
	rWireBreakMa	: REAL;	// Wire Break Below This Signal (mA)
	rOverRangeMa	: REAL;	// Out of Range Above This Signal (mA)
	tDebounce		: TIME;	// Fault Debounce Time
	
END_STRUCT
END_TYPE
