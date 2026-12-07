(*==============================================================================
	Name		: Deactivate
	Brief		: Move to the Inactive End
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Move to the Inactive End

METHOD Deactivate


// --- Command the Inactive End ---

IF l_xFaultFree THEN
	
	l_xCmdInactive	:= TRUE;
	l_xCmdActive	:= FALSE;
	l_xAtActive		:= FALSE;
	
END_IF
