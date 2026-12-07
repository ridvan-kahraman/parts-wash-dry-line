(*******************************************************************************
* Name		: EN_ChamberState
* Project	: Parts Wash Dry Line
* Brief		: Steps of A Wash or Rinse Chamber Cycle
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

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
