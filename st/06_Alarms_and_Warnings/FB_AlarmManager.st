(*==============================================================================
	Name		: FB_AlarmManager
	Brief		: Latched Alarm List With Acknowledge and First Alarm
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Latched Alarm List With Acknowledge and First Alarm

FUNCTION_BLOCK FB_AlarmManager

VAR_INPUT
	
	i_xAck	: BOOL;	// Acknowledge All Alarms (One Scan)
	
END_VAR

VAR_OUTPUT
	
	o_usiCount		: USINT;		// Number of Shown Alarms
	o_xAnyActive	: BOOL;			// At Least One Alarm Condition Present
	o_xAnyUnacked	: BOOL;			// At Least One Alarm Not Acknowledged
	o_eFirst		: EN_AlarmId;	// First Alarm Since the List Was Last Empty
	o_aeList		: ARRAY[EN_AlarmSlot.Slot1..EN_AlarmSlot.Slot8] OF EN_AlarmId;	// Shown Alarms In Identifier Order
	o_axShown		: ARRAY[EN_AlarmId.None..EN_AlarmId.UnloadTrayUnexpected] OF BOOL;	// Alarm Shown Per Identifier (For the HMI)
	
END_VAR

VAR
	
	l_astAlarm	: ARRAY[EN_AlarmId.None..EN_AlarmId.UnloadTrayUnexpected] OF ST_Alarm;	// Alarm Table
	l_eId		: EN_AlarmId;	// Alarm Table Index
	l_eSlot		: EN_AlarmSlot;	// Output List Slot
	
END_VAR


// --- Acknowledge ---

IF i_xAck THEN
	
	FOR l_eId := EN_AlarmId.EStop TO EN_AlarmId.UnloadTrayUnexpected DO
		
		l_astAlarm[l_eId].xUnacked := FALSE;
		
	END_FOR
	
END_IF



// --- Alarm List ---

o_usiCount		:= USINT#0;
o_xAnyActive	:= FALSE;
o_xAnyUnacked	:= FALSE;

FOR l_eSlot := EN_AlarmSlot.Slot1 TO EN_AlarmSlot.Slot8 DO
	
	o_aeList[l_eSlot] := EN_AlarmId.None;
	
END_FOR

FOR l_eId := EN_AlarmId.EStop TO EN_AlarmId.UnloadTrayUnexpected DO
	
	// Acknowledged Alarms Leave the List When Their Condition Is Gone
	IF	l_astAlarm[l_eId].xLatched			AND
		NOT l_astAlarm[l_eId].xUnacked		AND
		NOT l_astAlarm[l_eId].xCondition	THEN
		
		l_astAlarm[l_eId].xLatched := FALSE;
		
	END_IF
	
	o_axShown[l_eId] := l_astAlarm[l_eId].xLatched;
	
	IF l_astAlarm[l_eId].xLatched THEN
		
		o_usiCount		:= o_usiCount + USINT#1;
		o_xAnyUnacked	:= o_xAnyUnacked OR l_astAlarm[l_eId].xUnacked;
		
		// Put the Alarm Into the First Free Slot of the List
		FOR l_eSlot := EN_AlarmSlot.Slot1 TO EN_AlarmSlot.Slot8 DO
			
			IF o_aeList[l_eSlot] = EN_AlarmId.None THEN
				
				o_aeList[l_eSlot] := l_astAlarm[l_eId].eId;
				EXIT;
				
			END_IF
			
		END_FOR
		
	END_IF
	
	o_xAnyActive := o_xAnyActive OR l_astAlarm[l_eId].xCondition;
	
END_FOR

IF o_usiCount = USINT#0 THEN
	
	o_eFirst := EN_AlarmId.None;
	
END_IF
