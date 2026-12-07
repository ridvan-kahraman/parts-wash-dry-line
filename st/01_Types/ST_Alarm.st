(*==============================================================================
	Name		: ST_Alarm
	Brief		: One Entry of the Alarm List
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// One Entry of the Alarm List

TYPE ST_Alarm :
STRUCT
	
	eId			: EN_AlarmId;	// Alarm Identifier
	xCondition	: BOOL;			// Alarm Condition Present Now
	xLatched	: BOOL;			// Alarm Shown Until Acknowledged and Cleared
	xUnacked	: BOOL;			// Alarm Not Acknowledged Yet
	
END_STRUCT
END_TYPE
