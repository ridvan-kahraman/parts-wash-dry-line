(*******************************************************************************
* Name		: Get
* Project	: Parts Wash Dry Line
* Brief		: Read If the Actuator Is at the Inactive End
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Read If the Actuator Is at the Inactive End

VAR
	
END_VAR


// --- Inactive End Switch Set, Active End Switch Clear ---

IsInactive := i_xInactiveEnd AND NOT i_xActiveEnd;
