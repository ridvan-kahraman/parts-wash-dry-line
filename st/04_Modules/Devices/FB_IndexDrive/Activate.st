(*******************************************************************************
* Name		: Activate
* Project	: Parts Wash Dry Line
* Brief		: Start One Index Move
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Start One Index Move

METHOD Activate


// --- Start One Index Move ---

IF l_xFaultFree AND NOT l_xRun THEN
	
	l_xRun		:= TRUE;
	l_xLeft		:= NOT i_xAtPosition;
	l_xInPos	:= FALSE;
	
END_IF
