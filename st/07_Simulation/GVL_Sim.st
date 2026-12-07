(*==============================================================================
	Name		: GVL_Sim
	Brief		: Simulation Switches and Model State
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Simulation Switches and Model State

{attribute 'qualified_only'}

VAR_GLOBAL
	
	// Simulation Control
	g_xSimEnable		: BOOL := TRUE;		// Simulation Writes the Inputs (Set FALSE on a Real Controller)
	g_xSimAutoOperator	: BOOL := TRUE;		// Simulated Operator Loads, Unloads and Confirms
	g_stSimFault		: ST_SimFaultCmd;	// Fault Injection Switches
	
	// Simulated Trays
	g_axSimTray			: ARRAY[EN_LinePos.Load..EN_LinePos.Unload] OF BOOL;	// Simulated Tray Per Position
	
END_VAR
