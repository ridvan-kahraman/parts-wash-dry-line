(*==============================================================================
	Name		: EN_ChamberState
	Brief		: Steps of A Wash or Rinse Chamber Cycle
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Steps of A Wash or Rinse Chamber Cycle

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_ChamberState :
(
	
	Idle		:=	0,	// Waiting for Start
	DoorClosing	:=	10,	// Closing the Chamber Door
	HeatWait	:=	20,	// Waiting for Bath Temperature
	Spraying	:=	30,	// Spray Pump Running
	Dripping	:=	40,	// Drip Time Before Door Opens
	DoorOpening	:=	50,	// Opening the Chamber Door
	Done		:=	60,	// Cycle Done, Waiting for Index
	Hold		:=	80,	// Cycle Paused
	Fault		:=	90	// Station Fault, Reset Required
	
)USINT;
END_TYPE
