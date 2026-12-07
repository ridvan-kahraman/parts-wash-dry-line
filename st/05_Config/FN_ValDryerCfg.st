(*==============================================================================
	Name		: FN_ValDryerCfg
	Brief		: Check the Dryer Configuration Before Use
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Check the Dryer Configuration Before Use

FUNCTION FN_ValDryerCfg : BOOL

VAR_INPUT
	
	i_stCfg	: ST_DryerCfg;	// Dryer Configuration to Check
	
END_VAR

VAR
	
	l_xOk	: BOOL;	// All Checks Passed So Far
	
END_VAR


// --- Plausibility Checks ---

l_xOk			:= (i_stCfg.rSetpoint > i_stCfg.stTempSens.rTempMin) AND (i_stCfg.rSetpoint < i_stCfg.stHeater.rOverTemp);
l_xOk			:= l_xOk AND (i_stCfg.stHeater.rOverTemp < i_stCfg.stTempSens.rTempMax) AND (i_stCfg.stHeater.rHysteresis > REAL#0.0);
l_xOk			:= l_xOk AND (i_stCfg.tDry > T#0S) AND (i_stCfg.tAirflowTimeout > T#0S);
l_xOk			:= l_xOk AND (i_stCfg.stDoor.tMoveTimeout > T#0S);
FN_ValDryerCfg	:= l_xOk;
