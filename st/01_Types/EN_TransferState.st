(*==============================================================================
	Name		: EN_TransferState
	Brief		: Steps of the Tray Transfer
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Steps of the Tray Transfer

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TransferState :
(
	
	Idle		:=	0,	// Waiting for Start
	Leaving		:=	10,	// Drive Leaving the Index Position
	Indexing	:=	20,	// Drive Moving to the Next Index Position
	Done		:=	30,	// Index Done, Waiting for the Stations
	Fault		:=	90	// Transfer Fault, Reset Required
	
)USINT;
END_TYPE
