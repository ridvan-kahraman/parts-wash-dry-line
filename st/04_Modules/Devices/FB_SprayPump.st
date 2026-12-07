(*==============================================================================
	Name		: FB_SprayPump
	Brief		: Spray Pump With Dry-Run Protection and Pressure Check
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Spray Pump With Dry-Run Protection and Pressure Check

FUNCTION_BLOCK FB_SprayPump

VAR_INPUT
	
	i_xRun			: BOOL;			// Run Request (From the Station)
	i_xLevelOk		: BOOL;			// Bath Level Above the Pump Suction
	i_xPressureOk	: BOOL;			// Spray Pressure Switch
	i_xReset		: BOOL;			// Fault Reset (One Scan)
	i_stCfg			: ST_PumpCfg;	// Pump Configuration
	
END_VAR

VAR_OUTPUT
	
	o_xMotorOut		: BOOL;			// Pump Motor Contactor
	o_xRunning		: BOOL;			// Pump Running With Spray Pressure
	o_xFaultFree	: BOOL := TRUE;	// No Latched Fault
	o_eFault		: EN_PumpFault;	// Latched Fault Code
	
END_VAR

VAR
	
	l_tonLevel		: TON;	// Low Level Debounce
	l_tonPressure	: TON;	// Pressure Build-Up Timeout
	
END_VAR


// --- Supervision ---

l_tonLevel(
	IN	:= i_xRun AND NOT i_xLevelOk,
	PT	:= i_stCfg.tLevelDebounce);

l_tonPressure(
	IN	:= o_xMotorOut AND NOT i_xPressureOk,
	PT	:= i_stCfg.tPressureTimeout);



// --- Fault Code ---

IF i_xReset THEN
	
	o_eFault		:= EN_PumpFault.None;
	o_xFaultFree	:= TRUE;
	
END_IF

IF o_xFaultFree THEN
	
	IF l_tonLevel.Q THEN
		
		o_eFault := EN_PumpFault.DryRun;
		
	ELSIF l_tonPressure.Q THEN
		
		o_eFault := EN_PumpFault.NoPressure;
		
	END_IF
	
	o_xFaultFree := o_eFault = EN_PumpFault.None;
	
END_IF



// --- Motor ---

// The Pump Never Runs on A Low Bath Level
o_xMotorOut	:= i_xRun AND i_xLevelOk AND o_xFaultFree;
o_xRunning	:= o_xMotorOut AND i_xPressureOk;
