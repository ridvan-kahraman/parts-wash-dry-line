(*==============================================================================
	Name		: Get
	Brief		: Read If the Actuator Is at the Inactive End
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Read If the Actuator Is at the Inactive End

VAR
	
END_VAR


// --- Inactive End Switch Set, Active End Switch Clear ---

IsInactive := i_xInactiveEnd AND NOT i_xActiveEnd;
