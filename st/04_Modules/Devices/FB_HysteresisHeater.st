(*==============================================================================
	Name		: FB_HysteresisHeater
	Brief		: On-Off Heater With Hysteresis, Over-Temperature and Heat-Up Check
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// On-Off Heater With Hysteresis, Over-Temperature and Heat-Up Check

FUNCTION_BLOCK FB_HysteresisHeater

VAR_INPUT
	
	i_xEnable		: BOOL;			// Heating Requested
	i_rSetpoint		: REAL;			// Temperature Setpoint (degC)
	i_rTemp			: REAL;			// Measured Temperature (degC)
	i_xTempValid	: BOOL;			// Measured Temperature Valid
	i_xReset		: BOOL;			// Fault Reset (One Scan)
	i_stCfg			: ST_HeaterCfg;	// Heater Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xHeaterOut	: BOOL;				// Heater Contactor
	o_xAtTemp		: BOOL;				// Temperature at or Above Setpoint Minus Hysteresis
	o_xFaultFree	: BOOL := TRUE;		// No Latched Fault
	o_eFault		: EN_HeaterFault;	// Latched Fault Code
	
END_VAR

VAR
	
	l_xHeat		: BOOL;	// Hysteresis State
	l_xReached	: BOOL;	// Setpoint Reached Since Enable
	l_tonHeatUp	: TON;	// Heat-Up Timeout
	
END_VAR


// --- Hysteresis ---

IF i_rTemp < i_rSetpoint - i_stCfg.rHysteresis THEN
	
	l_xHeat := TRUE;
	
ELSIF i_rTemp >= i_rSetpoint THEN
	
	l_xHeat := FALSE;
	
END_IF

o_xAtTemp := i_xTempValid AND (i_rTemp >= i_rSetpoint - i_stCfg.rHysteresis);



// --- Heat-Up Supervision ---

IF NOT i_xEnable THEN
	
	l_xReached := FALSE;
	
ELSIF o_xAtTemp THEN
	
	l_xReached := TRUE;
	
END_IF

l_tonHeatUp(
	IN	:= i_xEnable AND NOT l_xReached AND o_xFaultFree,
	PT	:= i_stCfg.tHeatUpTimeout);



// --- Fault Code ---

IF i_xReset THEN
	
	o_eFault		:= EN_HeaterFault.None;
	o_xFaultFree	:= TRUE;
	
END_IF

IF o_xFaultFree THEN
	
	IF i_xEnable AND NOT i_xTempValid THEN
		
		o_eFault := EN_HeaterFault.SensorFault;
		
	ELSIF i_xTempValid AND (i_rTemp > i_stCfg.rOverTemp) THEN
		
		o_eFault := EN_HeaterFault.OverTemp;
		
	ELSIF l_tonHeatUp.Q THEN
		
		o_eFault := EN_HeaterFault.HeatUpTimeout;
		
	END_IF
	
	o_xFaultFree := o_eFault = EN_HeaterFault.None;
	
END_IF



// --- Heater ---

o_xHeaterOut := i_xEnable AND l_xHeat AND i_xTempValid AND o_xFaultFree;
