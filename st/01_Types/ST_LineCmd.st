(*******************************************************************************
* Name		: ST_LineCmd
* Project	: Parts Wash Dry Line
* Brief		: Operator Commands From the HMI
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Operator Commands From the HMI

TYPE ST_LineCmd :
STRUCT
	
	xStart			: BOOL;	// Start or Resume the Automatic Cycle (Momentary)
	xStop			: BOOL;	// Cycle Stop (Momentary)
	xHold			: BOOL;	// Pause the Cycle (Momentary)
	xReset			: BOOL;	// Fault Reset and Alarm Acknowledge (Momentary)
	xLoadConfirm	: BOOL;	// Load Station Confirm (Momentary)
	xUnloadConfirm	: BOOL;	// Unload Station Confirm (Momentary)
	
END_STRUCT
END_TYPE
