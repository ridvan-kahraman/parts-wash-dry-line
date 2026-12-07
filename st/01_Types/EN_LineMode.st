(*==============================================================================
	Name		: EN_LineMode
	Brief		: Operating Mode of the Line
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Operating Mode of the Line

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_LineMode :
(
	
	Stopped		:=	0,	// Line Stopped, No Station Starts
	Auto		:=	10,	// Automatic Cycle Running
	Hold		:=	20,	// Cycle Paused by the Operator
	Stopping	:=	30,	// Finishing the Running Station Cycles
	Fault		:=	90	// Line Fault, Reset Required
	
)USINT;
END_TYPE
