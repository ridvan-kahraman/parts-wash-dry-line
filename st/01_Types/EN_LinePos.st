(*==============================================================================
	Name		: EN_LinePos
	Brief		: Tray Positions Along the Line
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Tray Positions Along the Line

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_LinePos :
(
	
	Load	:=	0,	// Load Station
	Wash	:=	1,	// Wash Chamber
	Rinse	:=	2,	// Rinse Chamber
	Dry		:=	3,	// Dryer
	Unload	:=	4	// Unload Station
	
)USINT;
END_TYPE
