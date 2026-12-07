(*==============================================================================
	Name		: FB_AirFan
	Brief		: Dryer Fan With Airflow Check
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Dryer Fan With Airflow Check

FUNCTION_BLOCK FB_AirFan

VAR_INPUT
	
	i_xRun				: BOOL;	// Run Request (From the Station)
	i_xAirflowOk		: BOOL;	// Airflow Switch
	i_xReset			: BOOL;	// Fault Reset (One Scan)
	i_tAirflowTimeout	: TIME;	// Timeout for the Airflow Switch After Start
	
END_VAR

VAR_OUTPUT
	
	o_xFanOut		: BOOL;			// Fan Contactor
	o_xRunning		: BOOL;			// Fan Running With Airflow
	o_xFaultFree	: BOOL := TRUE;	// No Latched Fault
	o_eFault		: EN_FanFault;	// Latched Fault Code
	
END_VAR

VAR
	
	l_tonAirflow	: TON;	// Airflow Timeout
	
END_VAR


// --- Supervision ---

l_tonAirflow(
	IN	:= o_xFanOut AND NOT i_xAirflowOk,
	PT	:= i_tAirflowTimeout);



// --- Fault Code ---

IF i_xReset THEN
	
	o_eFault		:= EN_FanFault.None;
	o_xFaultFree	:= TRUE;
	
END_IF

IF o_xFaultFree AND l_tonAirflow.Q THEN
	
	o_eFault		:= EN_FanFault.NoAirflow;
	o_xFaultFree	:= FALSE;
	
END_IF



// --- Fan ---

o_xFanOut	:= i_xRun AND o_xFaultFree;
o_xRunning	:= o_xFanOut AND i_xAirflowOk;
