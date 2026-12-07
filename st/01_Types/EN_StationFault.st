(*==============================================================================
	Name		: EN_StationFault
	Brief		: Fault Codes of A Station
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Fault Codes of A Station

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_StationFault :
(
	
	None			:=	0,	// No Fault
	DeviceFault		:=	1,	// A Device of the Station Has A Fault
	StepTimeout		:=	2,	// Step Not Finished In Time
	TrayLost		:=	3,	// Tray Gone During the Cycle
	DoorNotSafe		:=	4,	// A Chamber Door Left the Open End During Transfer
	InvalidCfg		:=	5,	// Station Configuration Not Valid
	TrayUnexpected	:=	6	// Tray Found on An Emptied Position
	
)USINT;
END_TYPE
