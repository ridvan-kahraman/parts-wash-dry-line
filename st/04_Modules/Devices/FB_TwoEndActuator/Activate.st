(*******************************************************************************
* Name		: Activate
* Project	: Parts Wash Dry Line
* Brief		: Move to the Active End
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Move to the Active End

METHOD Activate


// --- Command the Active End ---

IF l_xFaultFree THEN
	
	l_xCmdActive	:= TRUE;
	l_xCmdInactive	:= FALSE;
	l_xAtInactive	:= FALSE;
	
END_IF
