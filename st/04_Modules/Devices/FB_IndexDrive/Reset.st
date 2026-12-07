(*==============================================================================
	Name		: Reset
	Brief		: Clear the Latched Fault and the Move
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Clear the Latched Fault and the Move

METHOD Reset


// --- Clear Fault and Move ---

o_eFault		:= EN_ActuatorFault.None;
l_xFaultFree	:= TRUE;
l_xRun			:= FALSE;
l_xLeft			:= FALSE;
l_xInPos		:= FALSE;
