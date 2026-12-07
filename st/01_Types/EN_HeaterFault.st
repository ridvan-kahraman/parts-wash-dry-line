(*******************************************************************************
* Name		: EN_HeaterFault
* Project	: Parts Wash Dry Line
* Brief		: Fault Codes of A Hysteresis Heater
* Version	: v1.0.0
* Date		: 2026-12-06
* Author	: Ridvan Kahraman
* Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
*******************************************************************************)

/// Fault Codes of A Hysteresis Heater

{attribute 'qualified_only'}
{attribute 'strict'}

TYPE EN_HeaterFault :
(
	
	None			:=	0,	// No Fault
	SensorFault		:=	1,	// Temperature Value Not Valid
	OverTemp		:=	2,	// Temperature Above the Trip Limit
	HeatUpTimeout	:=	3	// Setpoint Not Reached In Time
	
)USINT;
END_TYPE
