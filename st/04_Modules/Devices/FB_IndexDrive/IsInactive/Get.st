(*==============================================================================
	Name		: Get
	Brief		: Read If the Drive Is Stopped at An Index Position
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Read If the Drive Is Stopped at An Index Position

VAR
	
END_VAR


// --- Stopped and Position Sensor Active ---

IsInactive := NOT l_xRun AND i_xAtPosition;
