(*==============================================================================
	Name		: EN_DryerState
	Brief		: Steps of A Dryer Cycle
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Steps of A Dryer Cycle

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_DryerState :
(
	
	Idle		:=	0,	// Waiting for Start
	DoorClosing	:=	10,	// Closing the Dryer Door
	Drying		:=	20,	// Fan and Heater Running
	CoolDown	:=	30,	// Heater Off, Fan Running
	DoorOpening	:=	40,	// Opening the Dryer Door
	Done		:=	50,	// Cycle Done, Waiting for Index
	Hold		:=	80,	// Cycle Paused
	Fault		:=	90	// Station Fault, Reset Required
	
)USINT;
END_TYPE
