(*==============================================================================
	Name		: PRG_HmiOverview
	Brief		: Display Values for Visu_Overview
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-07
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Display Values for Visu_Overview

PROGRAM PRG_HmiOverview

VAR
	
	// Bar Positions
	iPxWashTemp		: INT;	// Bar Position of GVL_Hmi.g_stStatus.rWashTemp (Pixels)
	iPxRinseTemp	: INT;	// Bar Position of GVL_Hmi.g_stStatus.rRinseTemp (Pixels)
	iPxDryTemp		: INT;	// Bar Position of GVL_Hmi.g_stStatus.rDryTemp (Pixels)
	
END_VAR

VAR CONSTANT
	
	// Constants
	c_rWashTempMin		: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rWashTemp
	c_rWashTempSpan		: REAL := REAL#100.0;	// Scale Span of GVL_Hmi.g_stStatus.rWashTemp
	c_rBarLenPx			: REAL := REAL#347.0;	// Bar Length (Pixels)
	c_rRinseTempMin		: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rRinseTemp
	c_rRinseTempSpan	: REAL := REAL#100.0;	// Scale Span of GVL_Hmi.g_stStatus.rRinseTemp
	c_rDryTempMin		: REAL := REAL#0.0;		// Scale Minimum of GVL_Hmi.g_stStatus.rDryTemp
	c_rDryTempSpan		: REAL := REAL#120.0;	// Scale Span of GVL_Hmi.g_stStatus.rDryTemp
	
END_VAR


// --- Bar Positions ---

iPxWashTemp		:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rWashTemp - c_rWashTempMin) / c_rWashTempSpan, REAL#1.0) * c_rBarLenPx);
iPxRinseTemp	:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rRinseTemp - c_rRinseTempMin) / c_rRinseTempSpan, REAL#1.0) * c_rBarLenPx);
iPxDryTemp		:= REAL_TO_INT(LIMIT(REAL#0.0, (GVL_Hmi.g_stStatus.rDryTemp - c_rDryTempMin) / c_rDryTempSpan, REAL#1.0) * c_rBarLenPx);
