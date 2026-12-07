(*==============================================================================
	Name		: FN_ScaleAna
	Brief		: Scale An Analog Signal Linearly to Engineering Units
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Scale An Analog Signal Linearly to Engineering Units

FUNCTION FN_ScaleAna : REAL

VAR_INPUT
	
	i_rRaw		: REAL;	// Raw Signal
	i_rRawMin	: REAL;	// Raw Signal at Range Start
	i_rRawMax	: REAL;	// Raw Signal at Range End
	i_rEuMin	: REAL;	// Engineering Value at Range Start
	i_rEuMax	: REAL;	// Engineering Value at Range End
	
END_VAR

VAR
	
	l_rRaw	: REAL;	// Raw Signal Clamped to the Range
	
END_VAR


// --- Linear Scaling ---

IF i_rRawMax <= i_rRawMin THEN
	
	// Empty Raw Range: Return the Range Start
	FN_ScaleAna := i_rEuMin;
	
ELSE
	
	l_rRaw		:= LIMIT(i_rRawMin, i_rRaw, i_rRawMax);
	FN_ScaleAna	:= i_rEuMin + (l_rRaw - i_rRawMin) * (i_rEuMax - i_rEuMin) / (i_rRawMax - i_rRawMin);
	
END_IF
