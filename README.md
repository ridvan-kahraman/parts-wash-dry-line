# Parts Wash Dry Line

CODESYS V3.5 control project for an automatic parts washing line. Trays of machined parts pass a load station, a wash chamber, a rinse chamber, a hot air dryer and an unload station. A walking beam transfer moves every tray one position forward at the same time.

> [!NOTE]
> GitHub has no IEC 61131-3 Structured Text highlighting, so `.st` files are mapped to Pascal, its closest relative. **The "Pascal" label on each repo means Structured Text.**

All logic is written in Structured Text. The project runs in the CODESYS simulation with a built-in process model, so no hardware is needed.

> **Not a Real Machine.** This is a demonstration and training project. The line, its stations, I/O, timings and alarms are an invented scenario. It was never commissioned or run on a real machine.

> **Not a Safety Design.** The emergency stop and the chamber door interlocks belong in a hardwired safety chain (safety relay or safety PLC). This program only reads the state of that chain (`g_xEStopOk`) and reacts to it. It is not a safety PLC design and does not replace a risk assessment.

## Requirements

- CODESYS V3.5 SP21 (created and compiled with 3.5.21.0)
- CODESYS Control Win V3 simulation, no hardware needed
- Libraries: Standard, plus the CODESYS visualization and alarm libraries that the visualization adds

The project compiles with 0 errors and 0 warnings.

> **Windows with Turkish Regional Format (tr-TR):** CODESYS 3.5.21.0 then reports C138 "No matching 'FB_Init' method found" for the visualization and alarm objects (`CharBufferString`, `VisuClientObjectMgr`). Start CODESYS with the en-US culture, for example with a startup script (`--runscript`) that sets `CultureInfo.DefaultThreadCurrentCulture` to en-US, or set the Windows format to English.

## The Line

```
 Load  ->  Wash  ->  Rinse  ->  Dryer  ->  Unload
  |         |         |          |          |
  operator  door      door       door       operator
            heater    heater     heater
            pump      pump       fan
 <---------------- transfer drive ---------------->
```

| Station | Cycle | Default Values |
| --- | --- | --- |
| Load | Operator places a tray (or none) and presses Confirm | |
| Wash | Close door, wait for bath temperature, spray, drip, open door | 60 degC, 30 s spray, 10 s drip |
| Rinse | Same steps as wash | 40 degC, 20 s spray, 10 s drip |
| Dryer | Close door, hot air with fan, cool down with fan only, open door | 70 degC, 45 s drying, 15 s cool-down |
| Unload | Operator takes the tray off and presses Confirm | |
| Transfer | Starts only when every station is done and every door is open | 2 s to leave, 8 s to the next position |

A station without a tray only makes sure its door is open. When all five stations are done, the transfer moves the trays and the next cycle starts.

## Line Modes

| Mode | Meaning |
| --- | --- |
| Stopped | Nothing starts. Start goes to Auto. |
| Auto | Automatic cycle. Hold pauses, Stop finishes the cycle. |
| Hold | Running cycles pause: doors and pumps stop, the bath heaters keep the temperature. Start resumes. |
| Stopping | Running station cycles finish, no new cycle and no new index starts. Then Stopped. Timeout 120 s. |
| Fault | Any station fault, emergency stop or low air pressure. Running cycles pause, heaters switch off. Reset clears the faults that are gone and returns to Stopped. |

## Architecture

| Layer | Objects |
| --- | --- |
| Devices | `I_Actuator`, `FB_TwoEndActuator` (doors), `FB_IndexDrive` (transfer), `FB_SprayPump`, `FB_TempSensor`, `FB_HysteresisHeater`, `FB_AirFan`, `FN_ScaleAna` |
| Stations | `FB_ChamberStation` (wash and rinse), `FB_DryerStation`, `FB_OperatorStation` (load and unload), `FB_TransferStation` |
| Coordinator | `PRG_Main`: line mode, station handshake, outputs, stack light |
| Alarms | `FB_AlarmManager`, `PRG_Alarms`, `FN_AlarmText` |
| HMI | `GVL_Hmi` (commands and status), `PRG_Hmi`; visualizations `Visu_Overview` (start page) and `Visu_Alarms` with the CODESYS alarm configuration `AG_HMI`; screen layout in `src/parts_wash_dry_line.hmi.json` |
| Simulation | `PRG_Simulation`, `FB_SimDoor`, `FB_SimThermal`, `FB_SimTransfer`, `GVL_Sim` |
| Configuration | `GVL_LineCfgDflt` (constant defaults), `FN_ValChamberCfg`, `FN_ValDryerCfg` |

Every station and device is an enum state machine or a supervised block with a latched fault code and a `FaultFree` flag. Faults clear only on the central reset, and only when their cause is gone. Each station step has a step timer that restarts on every step change; the dryer fan runs on for the cool-down time after every stop, also on a fault, and the dryer heater runs only with airflow.

Task: `MainTask`, cyclic 10 ms, calls `PRG_Simulation`, `PRG_Main`, `PRG_Alarms` and `PRG_Hmi`. `VISU_TASK` (100 ms) runs the visualization and its helper programs `PRG_HmiHeader`, `PRG_HmiOverview` and `PRG_HmiAlarms`; CODESYS adds `AlarmManagerTask` for the alarm manager.

HMI objects for the visualization: `PRG_HmiHeader` (machine state and alarm counters of the top bar, shared by both pages), `PRG_HmiOverview`, `PRG_HmiAlarms`, `EN_HmiAlarmsAlarmRow` (one row per alarm, named after it), `IP_Overview`, `IP_Alarms`. They are built from `src/parts_wash_dry_line.hmi.json` and follow the same coding standard as the rest of the project, with one exception: `PRG_HmiAlarms` reads the alarm array that CODESYS generates for `AG_HMI` (`gen_ArrAllAlarms`) by an INT index, in one commented loop, because that array has no enum index.

## Alarms

35 alarms in groups: line (1 to 9), wash (10 to 19), rinse (20 to 29), dryer (30 to 39), transfer (40 to 49), load (50 to 59), unload (60 to 69). An alarm stays in the list until it is acknowledged and its cause is gone. The first alarm since the list was last empty is kept as `o_eFirst`. The red lamp flashes while an alarm is not acknowledged.

## Simulation

`GVL_Sim.g_xSimEnable` (default TRUE) lets `PRG_Simulation` write all inputs from a process model: doors take 1.5 s, the baths heat with a first-order model and a 4-20 mA sensor signal, spray pressure comes 0.5 s after the pump starts, airflow 1 s after the fan starts, and the transfer releases its position sensor for the move and shifts the trays. `g_xSimAutoOperator` (default TRUE) places and removes trays and presses the confirm buttons.

**Set `g_xSimEnable` to FALSE on a real controller**, otherwise the simulation overwrites the inputs.

Fault injection through `GVL_Sim.g_stSimFault`:

| Switch | Effect | Alarm |
| --- | --- | --- |
| `xEStop` | Emergency stop chain open | EStop |
| `xAirLow` | Air pressure low | AirPressureLow |
| `xWashDoorStuck` | Wash door closed switch stays off | WashDoorFault |
| `xWashNoPressure` | No wash spray pressure | WashPumpNoPressure |
| `xWashNoHeat` | Wash heater does not heat | WashHeatUpTimeout (900 s after line start) or WashStepTimeout (600 s in the heat wait step) |
| `xWashTrayLost` | Tray taken out of the wash chamber | WashTrayLost |
| `xRinseLowLevel` | Rinse bath level low | RinsePumpDryRun |
| `xRinseWireBreak` | Rinse sensor wire break | RinseTempSensFault |
| `xDryNoAirflow` | Dryer airflow switch stays off | DryNoAirflow |
| `xNoIndexSensor` | Transfer jammed between two positions | TransferNotIndexed |

## Running It

1. Open `src/parts_wash_dry_line.project` in CODESYS V3.5 SP21.
2. Build and check for 0 errors and 0 warnings.
3. Go online with the simulation (`Online > Simulation`, then `Online > Login`) and start the application.
4. Press Start on the `Visu_Overview` page (or set `GVL_Hmi.g_stCmd.xStart` to TRUE for one scan). With the simulated operator the line loads, washes, rinses, dries and unloads trays on its own.
5. Set a switch in `GVL_Sim.g_stSimFault` to inject a fault, clear it and press Reset.

## Folder Layout

- `src/parts_wash_dry_line.project`: The CODESYS Project
- `src/parts_wash_dry_line.hmi.json`: Source of the Two HMI Pages (Overview and Alarms) with Their Variable Bindings
- `st/`: Every Object Exported as a `.st` File, for Reading and Diffs
- `xml/`: PLCopen XML Export

## License

[MIT](LICENSE) © 2026 Ridvan Kahraman

CODESYS and its libraries, device descriptions and runtime components are not covered by this license. See [NOTICE](NOTICE).
