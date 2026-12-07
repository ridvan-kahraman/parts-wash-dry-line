(*******************************************************************************
* Name		: EN_TempSensFault
* Project	: Parts Wash Dry Line
* Brief		: Fault Codes of A 4-20 mA Temperature Sensor
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Fault Codes of A 4-20 mA Temperature Sensor

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_TempSensFault :
(
	
	None		:=	0,	// No Fault
	WireBreak	:=	1,	// Signal Below the Wire Break Limit
	OutOfRange	:=	2	// Signal Above the Measuring Range
	
)USINT;
END_TYPE
