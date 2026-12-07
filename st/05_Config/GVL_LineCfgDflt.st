(*==============================================================================
	Name		: GVL_LineCfgDflt
	Brief		: Default Configuration of the Line
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Default Configuration of the Line

{attribute 'qualified_only'}

VAR_GLOBAL CONSTANT
	
	// Line
	c_tStopTimeout	: TIME := T#120S;	// Max Time to Finish the Running Cycles After Stop
	c_tTrayDebounce	: TIME := T#500MS;	// Tray Sensor Debounce
	
	// Wash Chamber: 60 degC Bath, 30 s Spray, 10 s Drip
	c_stWashCfg : ST_ChamberCfg := (
			rSetpoint := 60.0, tSpray := T#30S, tDrip := T#10S, tHeatWaitTimeout := T#600S, tTrayDebounce := T#1S,
			stDoor := (tMoveTimeout := T#5S, tLeaveTimeout := T#0S, tDebounce := T#300MS),
			stPump := (tPressureTimeout := T#3S, tLevelDebounce := T#1S),
			stTempSens := (rMaMin := 4.0, rMaMax := 20.0, rTempMin := 0.0, rTempMax := 150.0, rWireBreakMa := 3.6, rOverRangeMa := 20.5, tDebounce := T#500MS),
			stHeater := (rHysteresis := 2.0, rOverTemp := 80.0, tHeatUpTimeout := T#900S)
		);
	
	// Rinse Chamber: 40 degC Bath, 20 s Spray, 10 s Drip
	c_stRinseCfg : ST_ChamberCfg := (
			rSetpoint := 40.0, tSpray := T#20S, tDrip := T#10S, tHeatWaitTimeout := T#600S, tTrayDebounce := T#1S,
			stDoor := (tMoveTimeout := T#5S, tLeaveTimeout := T#0S, tDebounce := T#300MS),
			stPump := (tPressureTimeout := T#3S, tLevelDebounce := T#1S),
			stTempSens := (rMaMin := 4.0, rMaMax := 20.0, rTempMin := 0.0, rTempMax := 150.0, rWireBreakMa := 3.6, rOverRangeMa := 20.5, tDebounce := T#500MS),
			stHeater := (rHysteresis := 2.0, rOverTemp := 60.0, tHeatUpTimeout := T#900S)
		);
	
	// Dryer: 70 degC Air, 45 s Drying, 15 s Cool-Down
	c_stDryCfg : ST_DryerCfg := (
			rSetpoint := 70.0, tDry := T#45S, tCoolDown := T#15S, tAirflowTimeout := T#2S, tTrayDebounce := T#1S,
			stDoor := (tMoveTimeout := T#5S, tLeaveTimeout := T#0S, tDebounce := T#300MS),
			stTempSens := (rMaMin := 4.0, rMaMax := 20.0, rTempMin := 0.0, rTempMax := 150.0, rWireBreakMa := 3.6, rOverRangeMa := 20.5, tDebounce := T#500MS),
			stHeater := (rHysteresis := 3.0, rOverTemp := 100.0, tHeatUpTimeout := T#30S)
		);
	
	// Operator Stations and Transfer
	c_stLoadCfg		: ST_OperatorCfg := (xExpectTray := TRUE, tTrayDebounce := T#500MS);						// Load Station
	c_stUnloadCfg	: ST_OperatorCfg := (xExpectTray := FALSE, tTrayDebounce := T#500MS);						// Unload Station
	c_stTransferCfg	: ST_ActuatorCfg := (tMoveTimeout := T#8S, tLeaveTimeout := T#2S, tDebounce := T#300MS);	// Transfer Drive
	
END_VAR
