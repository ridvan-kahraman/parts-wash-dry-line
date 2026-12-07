(*==============================================================================
	Name		: Get
	Brief		: Read If the Actuator Is at the Active End
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Read If the Actuator Is at the Active End

VAR
	
END_VAR


// --- Active End Switch Set, Inactive End Switch Clear ---

IsActive := i_xActiveEnd AND NOT i_xInactiveEnd;
