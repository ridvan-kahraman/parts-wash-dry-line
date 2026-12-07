(*==============================================================================
	Name		: Reset
	Brief		: Clear the Latched Fault and the Commands
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Clear the Latched Fault and the Commands

METHOD Reset


// --- Clear Fault and Commands ---

o_eFault		:= EN_ActuatorFault.None;
l_xFaultFree	:= TRUE;
l_xCmdActive	:= FALSE;
l_xCmdInactive	:= FALSE;
l_xAtActive		:= FALSE;
l_xAtInactive	:= FALSE;
