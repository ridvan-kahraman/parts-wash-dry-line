(*==============================================================================
	Name		: Activate
	Brief		: Start One Index Move
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Start One Index Move

METHOD Activate


// --- Start One Index Move ---

IF l_xFaultFree AND NOT l_xRun THEN
	
	l_xRun		:= TRUE;
	l_xLeft		:= NOT i_xAtPosition;
	l_xInPos	:= FALSE;
	
END_IF
