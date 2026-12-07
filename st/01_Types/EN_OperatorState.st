(*==============================================================================
	Name		: EN_OperatorState
	Brief		: Steps of A Load or Unload Station
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Steps of A Load or Unload Station

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_OperatorState :
(
	
	Idle		:=	0,	// Waiting for Start
	WaitTray	:=	10,	// Waiting for the Operator to Remove the Tray
	WaitConfirm	:=	20,	// Waiting for the Operator Confirm Button
	Done		:=	30,	// Station Done, Waiting for Index
	Fault		:=	90	// Station Fault, Reset Required
	
)USINT;
END_TYPE
