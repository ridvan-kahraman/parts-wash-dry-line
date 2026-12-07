(*==============================================================================
	Name		: EN_FanFault
	Brief		: Fault Codes of the Dryer Fan
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Fault Codes of the Dryer Fan

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_FanFault :
(
	
	None		:=	0,	// No Fault
	NoAirflow	:=	1	// No Airflow Signal While Running
	
)USINT;
END_TYPE
