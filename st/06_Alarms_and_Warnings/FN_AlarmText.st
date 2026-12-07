(*==============================================================================
	Name		: FN_AlarmText
	Brief		: Operator Text of An Alarm
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Operator Text of An Alarm

FUNCTION FN_AlarmText : STRING(60)

VAR_INPUT
	
	i_eId	: EN_AlarmId;	// Alarm Identifier
	
END_VAR


// --- Alarm Texts ---

CASE i_eId OF
	
	EN_AlarmId.None:
		
		FN_AlarmText := '';
		
	EN_AlarmId.EStop:
		
		FN_AlarmText := 'Emergency Stop Chain Open';
		
	EN_AlarmId.AirPressureLow:
		
		FN_AlarmText := 'Compressed Air Pressure Low';
		
	EN_AlarmId.StopTimeout:
		
		FN_AlarmText := 'Cycle Stop Not Finished in Time';
		
	EN_AlarmId.WashDoorFault:
		
		FN_AlarmText := 'Wash Door Fault';
		
	EN_AlarmId.WashPumpDryRun:
		
		FN_AlarmText := 'Wash Bath Level Too Low for the Pump';
		
	EN_AlarmId.WashPumpNoPressure:
		
		FN_AlarmText := 'Wash Spray Pressure Missing';
		
	EN_AlarmId.WashTempSensFault:
		
		FN_AlarmText := 'Wash Temperature Sensor Fault';
		
	EN_AlarmId.WashOverTemp:
		
		FN_AlarmText := 'Wash Bath Over-Temperature';
		
	EN_AlarmId.WashHeatUpTimeout:
		
		FN_AlarmText := 'Wash Bath Heat-Up Timeout';
		
	EN_AlarmId.WashStepTimeout:
		
		FN_AlarmText := 'Wash Step Timeout';
		
	EN_AlarmId.WashTrayLost:
		
		FN_AlarmText := 'Wash Tray Lost During the Cycle';
		
	EN_AlarmId.WashInvalidCfg:
		
		FN_AlarmText := 'Wash Configuration Not Valid';
		
	EN_AlarmId.RinseDoorFault:
		
		FN_AlarmText := 'Rinse Door Fault';
		
	EN_AlarmId.RinsePumpDryRun:
		
		FN_AlarmText := 'Rinse Bath Level Too Low for the Pump';
		
	EN_AlarmId.RinsePumpNoPressure:
		
		FN_AlarmText := 'Rinse Spray Pressure Missing';
		
	EN_AlarmId.RinseTempSensFault:
		
		FN_AlarmText := 'Rinse Temperature Sensor Fault';
		
	EN_AlarmId.RinseOverTemp:
		
		FN_AlarmText := 'Rinse Bath Over-Temperature';
		
	EN_AlarmId.RinseHeatUpTimeout:
		
		FN_AlarmText := 'Rinse Bath Heat-Up Timeout';
		
	EN_AlarmId.RinseStepTimeout:
		
		FN_AlarmText := 'Rinse Step Timeout';
		
	EN_AlarmId.RinseTrayLost:
		
		FN_AlarmText := 'Rinse Tray Lost During the Cycle';
		
	EN_AlarmId.RinseInvalidCfg:
		
		FN_AlarmText := 'Rinse Configuration Not Valid';
		
	EN_AlarmId.DryDoorFault:
		
		FN_AlarmText := 'Dryer Door Fault';
		
	EN_AlarmId.DryTempSensFault:
		
		FN_AlarmText := 'Dryer Temperature Sensor Fault';
		
	EN_AlarmId.DryOverTemp:
		
		FN_AlarmText := 'Dryer Over-Temperature';
		
	EN_AlarmId.DryHeatUpTimeout:
		
		FN_AlarmText := 'Dryer Heat-Up Timeout';
		
	EN_AlarmId.DryNoAirflow:
		
		FN_AlarmText := 'Dryer Airflow Missing';
		
	EN_AlarmId.DryStepTimeout:
		
		FN_AlarmText := 'Dryer Step Timeout';
		
	EN_AlarmId.DryTrayLost:
		
		FN_AlarmText := 'Dryer Tray Lost During the Cycle';
		
	EN_AlarmId.DryInvalidCfg:
		
		FN_AlarmText := 'Dryer Configuration Not Valid';
		
	EN_AlarmId.TransferNotLeft:
		
		FN_AlarmText := 'Transfer Did Not Leave the Index Position';
		
	EN_AlarmId.TransferNotIndexed:
		
		FN_AlarmText := 'Transfer Did Not Reach the Next Position';
		
	EN_AlarmId.TransferLostPosition:
		
		FN_AlarmText := 'Transfer Lost the Index Position';
		
	EN_AlarmId.TransferDoorNotSafe:
		
		FN_AlarmText := 'Chamber Door Not Open During Transfer';
		
	EN_AlarmId.LoadTrayLost:
		
		FN_AlarmText := 'Loaded Tray Gone Before the Index';
		
	EN_AlarmId.UnloadTrayUnexpected:
		
		FN_AlarmText := 'Tray on the Emptied Unload Station';
	
ELSE
	
	FN_AlarmText := 'Unknown Alarm';
	
END_CASE
