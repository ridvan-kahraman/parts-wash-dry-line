(*******************************************************************************
* Name		: ST_PumpCfg
* Project	: Parts Wash Dry Line
* Brief		: Configuration of A Spray Pump
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Configuration of A Spray Pump

TYPE ST_PumpCfg :
STRUCT
	
	tPressureTimeout	: TIME;	// Timeout to Build Up Spray Pressure
	tLevelDebounce		: TIME;	// Low Level Debounce Before the Dry-Run Trip
	
END_STRUCT
END_TYPE
