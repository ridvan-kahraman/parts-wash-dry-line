(*==============================================================================
	Name		: PRG_HmiAlarms
	Brief		: Display Values for Visu_Alarms
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-07
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Display Values for Visu_Alarms

PROGRAM PRG_HmiAlarms

VAR
	
	// Alarm Rows
	eRow			: EN_HmiAlarmsAlarmRow;				// Row Loop Variable
	axAlarmOpen		: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF BOOL;	// Row Shows (Alarm Not Normal)
	axAckNeeded		: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF BOOL;	// Row Shows Its Acknowledge Button
	axAckReq		: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF BOOL;	// Acknowledge Request Per Row (Set by the Row's Button)
	asAlarmState	: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF STRING(24);	// State Text Per Row
	asAlarmTime		: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF STRING(12);	// Time the Alarm Became Active (Local)
	aiRowShift		: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF INT;	// Upward Shift Per Row (Pixels, Closes Hidden Rows)
	xAnyOpen		: BOOL;								// Any Row Shows
	
	// Alarm Access
	iAlarmIdx		: INT;								// Index In the Generated CODESYS Alarm Array (-1 None)
	refAlarm		: REFERENCE TO AlarmManager.Alarm;	// The Row's CODESYS Alarm
	iShift			: INT;								// Running Upward Shift (Pixels)
	liUtcS			: LINT;								// Activation Time (UTC Seconds Since 1970)
	liLocalS		: LINT;								// Activation Time (Local Seconds Since 1970)
	dtAlarmTime		: DT;								// Local Time the Alarm Became Active
	
END_VAR

VAR CONSTANT
	
	// Constants
	c_liFileTimePerS	: LINT := LINT#10000000;	// FILETIME Steps Per Second (100-Nanosecond Steps)
	c_liEpochOffsetS	: LINT := LINT#11644473600;	// Seconds From 1601-01-01 to 1970-01-01
	c_liSecPerMin		: LINT := LINT#60;			// Seconds Per Minute
	c_aiAlarmIdx		: ARRAY[EN_HmiAlarmsAlarmRow.EStop..EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected] OF INT := [	// Index In the CODESYS Alarm Array Per Row (-1 Not A CODESYS Alarm)
			INT#0, INT#1, INT#2, INT#3, INT#4, INT#5, INT#6, INT#7, INT#8, INT#9,
			INT#10, INT#11, INT#12, INT#13, INT#14, INT#15, INT#16, INT#17, INT#18, INT#19,
			INT#20, INT#21, INT#22, INT#23, INT#24, INT#25, INT#26, INT#27, INT#28, INT#29,
			INT#30, INT#31, INT#32, INT#33, INT#34];
	c_iRowHeight		: INT := INT#38;			// Row Height (Pixels)
	
END_VAR


// --- Alarm Rows ---

// Fill the Rows From the Top: Each Row Moves Up by the Hidden Rows Above It
iShift		:= INT#0;
xAnyOpen	:= FALSE;

FOR eRow := EN_HmiAlarmsAlarmRow.EStop TO EN_HmiAlarmsAlarmRow.UnloadTrayUnexpected DO
	
	iAlarmIdx := c_aiAlarmIdx[eRow];
	
	IF iAlarmIdx >= INT#0 THEN
		
		// Rule 24 Exception: CODESYS Generates Its Alarm Array With INT Index Only
		refAlarm REF= __Alm__GVL.g_inst.gen_Inst_AG_HMI_AlarmGroup.gen_ArrAllAlarms[iAlarmIdx];
		axAlarmOpen[eRow] := refAlarm.m_eState <> AlarmManager.AlarmState.Normal;
		
		CASE refAlarm.m_eState OF
			
			AlarmManager.AlarmState.Pending:
				
				asAlarmState[eRow]	:= 'pending';
				axAckNeeded[eRow]	:= FALSE;
				
			AlarmManager.AlarmState.Active:
				
				asAlarmState[eRow]	:= 'active';
				axAckNeeded[eRow]	:= FALSE;
				
			AlarmManager.AlarmState.WaitingForConfirmation,
			AlarmManager.AlarmState.InactiveUnacknowledged:
				
				asAlarmState[eRow]	:= 'cleared';
				axAckNeeded[eRow]	:= TRUE;
				
			AlarmManager.AlarmState.ActiveAcknowledged:
				
				asAlarmState[eRow]	:= 'acknowledged';
				axAckNeeded[eRow]	:= FALSE;
			
		ELSE
			
			asAlarmState[eRow]	:= '';
			axAckNeeded[eRow]	:= FALSE;
			
		END_CASE
		
		// Acknowledge Request From the Row's Button (Cleared Here)
		IF axAckReq[eRow] THEN
			
			refAlarm.Acknowledge	:= TRUE;
			axAckReq[eRow]			:= FALSE;
			
		END_IF
		
		IF axAlarmOpen[eRow] THEN
			
			// FILETIME (UTC, Since 1601) to Seconds Since 1970, Then the Local Offset (Minutes)
			liUtcS				:= refAlarm.m_liTimestampActive / c_liFileTimePerS - c_liEpochOffsetS;
			liLocalS			:= liUtcS + INT_TO_LINT(refAlarm.m_iOffsetActive) * c_liSecPerMin;
			dtAlarmTime			:= LINT_TO_DT(liLocalS);
			asAlarmTime[eRow]	:= RIGHT(DT_TO_STRING(dtAlarmTime), INT#8);
			
		END_IF
		
	ELSE
		
		asAlarmState[eRow]	:= '';
		axAckNeeded[eRow]	:= FALSE;
		axAckReq[eRow]		:= FALSE;
		
	END_IF
	
	aiRowShift[eRow]	:= iShift;
	xAnyOpen			:= xAnyOpen OR axAlarmOpen[eRow];
	
	IF NOT axAlarmOpen[eRow] THEN
		
		iShift := iShift - c_iRowHeight;
		
	END_IF
	
END_FOR
