(*==============================================================================
	Name		: ST_OperatorCfg
	Brief		: Configuration of A Load or Unload Station
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Configuration of A Load or Unload Station

TYPE ST_OperatorCfg :
STRUCT
	
	xExpectTray		: BOOL;	// TRUE: Load Station, FALSE: Unload Station
	tTrayDebounce	: TIME;	// Tray Sensor Debounce
	
END_STRUCT
END_TYPE
