(*==============================================================================
	Name		: ST_ActuatorCfg
	Brief		: Configuration of A Two-End Actuator or Index Drive
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Configuration of A Two-End Actuator or Index Drive

TYPE ST_ActuatorCfg :
STRUCT
	
	tMoveTimeout	: TIME;	// Timeout to Reach the Commanded End
	tLeaveTimeout	: TIME;	// Timeout to Leave the Index Position (Index Drive Only)
	tDebounce		: TIME;	// Debounce for Both Ends and Lost Position
	
END_STRUCT
END_TYPE
