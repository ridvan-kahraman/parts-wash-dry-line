(*==============================================================================
	Name		: FB_TempSensor
	Brief		: 4-20 mA Temperature Sensor With Wire Break and Range Check
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// 4-20 mA Temperature Sensor With Wire Break and Range Check

FUNCTION_BLOCK FB_TempSensor

VAR_INPUT
	
	i_rSignalMa	: REAL;				// Sensor Signal (mA)
	i_xReset	: BOOL;				// Fault Reset (One Scan)
	i_stCfg		: ST_TempSensCfg;	// Sensor Configuration
	
END_VAR

VAR_OUTPUT
	
	o_rTemp			: REAL;				// Temperature (degC), Range End on A Fault
	o_xDataValid	: BOOL;				// Temperature Valid for Control
	o_xFaultFree	: BOOL := TRUE;		// No Latched Fault
	o_eFault		: EN_TempSensFault;	// Latched Fault Code
	
END_VAR

VAR
	
	l_xCfgValid		: BOOL;	// Configuration Valid
	l_xSignalOk		: BOOL;	// Signal Inside the Wire Break and Over-Range Limits
	l_tonWireBreak	: TON;	// Wire Break Debounce
	l_tonOverRange	: TON;	// Over-Range Debounce
	
END_VAR


// --- Configuration Check ---

l_xCfgValid := (i_stCfg.rMaMax > i_stCfg.rMaMin) AND (i_stCfg.rTempMax > i_stCfg.rTempMin);



// --- Raw Signal Check ---

l_tonWireBreak(
	IN	:= i_rSignalMa < i_stCfg.rWireBreakMa,
	PT	:= i_stCfg.tDebounce);

l_tonOverRange(
	IN	:= i_rSignalMa > i_stCfg.rOverRangeMa,
	PT	:= i_stCfg.tDebounce);

l_xSignalOk := (i_rSignalMa >= i_stCfg.rWireBreakMa) AND (i_rSignalMa <= i_stCfg.rOverRangeMa);



// --- Fault Code ---

IF i_xReset THEN
	
	o_eFault		:= EN_TempSensFault.None;
	o_xFaultFree	:= TRUE;
	
END_IF

IF o_xFaultFree THEN
	
	IF l_tonWireBreak.Q THEN
		
		o_eFault := EN_TempSensFault.WireBreak;
		
	ELSIF l_tonOverRange.Q THEN
		
		o_eFault := EN_TempSensFault.OutOfRange;
		
	END_IF
	
	o_xFaultFree := o_eFault = EN_TempSensFault.None;
	
END_IF



// --- Validated Temperature ---

o_xDataValid := l_xCfgValid AND l_xSignalOk AND o_xFaultFree;

IF o_xDataValid THEN
	
	o_rTemp := FN_ScaleAna(
		i_rRaw		:= i_rSignalMa,
		i_rRawMin	:= i_stCfg.rMaMin,
		i_rRawMax	:= i_stCfg.rMaMax,
		i_rEuMin	:= i_stCfg.rTempMin,
		i_rEuMax	:= i_stCfg.rTempMax);
	
ELSE
	
	// Safe Default: Range End Keeps Every Heater Off
	o_rTemp := i_stCfg.rTempMax;
	
END_IF
