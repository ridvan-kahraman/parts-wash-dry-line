(*==============================================================================
	Name		: EN_PumpFault
	Brief		: Fault Codes of the Spray Pump
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Fault Codes of the Spray Pump

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_PumpFault :
(
	
	None		:=	0,	// No Fault
	DryRun		:=	1,	// Bath Level Too Low for the Pump
	NoPressure	:=	2	// No Spray Pressure While Running
	
)USINT;
END_TYPE
