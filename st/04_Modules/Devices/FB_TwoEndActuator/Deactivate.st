(*******************************************************************************
* Name		: Deactivate
* Project	: Parts Wash Dry Line
* Brief		: Move to the Inactive End
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Move to the Inactive End

METHOD Deactivate


// --- Command the Inactive End ---

IF l_xFaultFree THEN
	
	l_xCmdInactive	:= TRUE;
	l_xCmdActive	:= FALSE;
	l_xAtActive		:= FALSE;
	
END_IF
