(*==============================================================================
	Name		: Set
	Brief		: Report the Condition of One Alarm (Call Every Scan Before the FB)
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Report the Condition of One Alarm (Call Every Scan Before the FB)

METHOD Set

VAR_INPUT
	
	i_eId			: EN_AlarmId;	// Alarm Identifier
	i_xCondition	: BOOL;			// Alarm Condition Present Now
	
END_VAR


// --- Latch the Alarm ---

l_astAlarm[i_eId].eId			:= i_eId;
l_astAlarm[i_eId].xCondition	:= i_xCondition;

IF i_xCondition AND NOT l_astAlarm[i_eId].xLatched THEN
	
	l_astAlarm[i_eId].xLatched	:= TRUE;
	l_astAlarm[i_eId].xUnacked	:= TRUE;
	
	IF o_eFirst = EN_AlarmId.None THEN
		
		o_eFirst := i_eId;
		
	END_IF
	
END_IF
