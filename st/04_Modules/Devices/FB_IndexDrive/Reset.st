(*******************************************************************************
* Name		: Reset
* Project	: Parts Wash Dry Line
* Brief		: Clear the Latched Fault and the Move
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Clear the Latched Fault and the Move

METHOD Reset


// --- Clear Fault and Move ---

o_eFault		:= EN_ActuatorFault.None;
l_xFaultFree	:= TRUE;
l_xRun			:= FALSE;
l_xLeft			:= FALSE;
l_xInPos		:= FALSE;
