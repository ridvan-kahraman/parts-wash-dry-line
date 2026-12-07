(*==============================================================================
	Name		: EN_ActuatorFault
	Brief		: Fault Codes of Two-End Actuators and the Index Drive
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Fault Codes of Two-End Actuators and the Index Drive

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_ActuatorFault :
(
	
	None			:=	0,	// No Fault
	NotClosed		:=	1,	// Active End Not Reached In Time
	NotOpened		:=	2,	// Inactive End Not Reached In Time
	BothEnds		:=	3,	// Both End Switches Active
	LostPosition	:=	4,	// Reached End Lost Without Command
	NotLeft			:=	5,	// Drive Did Not Leave the Index Position
	NotIndexed		:=	6	// Drive Did Not Reach the Next Index Position
	
)USINT;
END_TYPE
