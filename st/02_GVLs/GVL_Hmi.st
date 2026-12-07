(*==============================================================================
	Name		: GVL_Hmi
	Brief		: Data Exchanged With the HMI
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Data Exchanged With the HMI

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Operator Interface
	g_stCmd		: ST_LineCmd;		// Operator Commands (From the HMI)
	g_stStatus	: ST_LineStatus;	// Line Status (To the HMI)
	
END_VAR
