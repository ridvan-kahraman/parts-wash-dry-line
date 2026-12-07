(*==============================================================================
	Name		: ST_LineStatus
	Brief		: Line Status for the HMI
--------------------------------------------------------------------------------
	Project		: Parts Wash Dry Line
	Version		: v1.0.0
	Date		: 2026-12-06
	Author		: Ridvan Kahraman (github.com/ridvan-kahraman)
	Copyright	: (c) 2026 Ridvan Kahraman (github.com/ridvan-kahraman)
==============================================================================*)

/// Line Status for the HMI

TYPE ST_LineStatus :
STRUCT
	
	eMode			: EN_LineMode;		// Line Mode
	eWashState		: EN_ChamberState;	// Wash Chamber Step
	eRinseState		: EN_ChamberState;	// Rinse Chamber Step
	eDryState		: EN_DryerState;	// Dryer Step
	eLoadState		: EN_OperatorState;	// Load Station Step
	eUnloadState	: EN_OperatorState;	// Unload Station Step
	eTransferState	: EN_TransferState;	// Transfer Step
	rWashTemp		: REAL;				// Wash Bath Temperature (degC)
	rRinseTemp		: REAL;				// Rinse Bath Temperature (degC)
	rDryTemp		: REAL;				// Dryer Air Temperature (degC)
	axTray			: ARRAY[EN_LinePos.Load..EN_LinePos.Unload] OF BOOL;	// Tray Present Per Position
	xLoadWait		: BOOL;				// Load Station Waits for the Operator
	xUnloadWait		: BOOL;				// Unload Station Waits for the Operator
	usiAlarmCount	: USINT;			// Number of Shown Alarms
	xAlarmUnacked	: BOOL;				// At Least One Alarm Not Acknowledged
	eFirstAlarm		: EN_AlarmId;		// First Alarm Since the Last Reset
	asAlarmText		: ARRAY[EN_AlarmSlot.Slot1..EN_AlarmSlot.Slot8] OF STRING(60);	// Texts of the First Shown Alarms
	xModeAuto		: BOOL;				// Line In Auto
	xModeHold		: BOOL;				// Line In Hold
	xModeStopping	: BOOL;				// Line Finishing Its Cycles
	xModeFault		: BOOL;				// Line In Fault
	xWashBusy		: BOOL;				// Wash Cycle Running
	xRinseBusy		: BOOL;				// Rinse Cycle Running
	xDryBusy		: BOOL;				// Dryer Cycle Running
	xTransferBusy	: BOOL;				// Transfer Moving
	xLoadFault		: BOOL;				// Load Station In Fault
	xWashFault		: BOOL;				// Wash Chamber In Fault
	xRinseFault		: BOOL;				// Rinse Chamber In Fault
	xDryFault		: BOOL;				// Dryer In Fault
	xUnloadFault	: BOOL;				// Unload Station In Fault
	xTransferFault	: BOOL;				// Transfer In Fault
	
END_STRUCT
END_TYPE
