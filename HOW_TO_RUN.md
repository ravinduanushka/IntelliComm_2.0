# IntelliComm 2.0: how to run

FPGA-based assistive communication device. Board: Digilent Nexys A7-100T (xc7a100tcsg324-1).
Module: EC5202 Digital System Design with HDL.

This file is newer than README.md, which describes only the first version.

## Folders

| Folder | Contents |
|---|---|
| rtl/ | Verilog design (top.v is the top module), memory files in rtl/mem/ |
| sim/ | Testbenches and run_all.py |
| constraints/ | Pin file for the Nexys A7-100T |
| bitstream/ | Ready-built top.bit |
| backend/ | Python backend (host mode) |
| frontend/ | React web interface |
| ml/ | Word prediction model (synthetic data) |
| shared/ | Vocabulary, sample profile, model files |
| tools/ | board_mirror.py (laptop screen), make_voice.py (voice clips) |
| docs/ | Documentation and presentation script |

## 1. Quick start: program the board

Open Vivado, then Open Hardware Manager > Open Target > Auto Connect > Program Device,
and choose bitstream/top.bit. Connect a VGA monitor and a speaker to the audio jack.

## 2. Build from source in Vivado

1. Create Project > RTL Project, part xc7a100tcsg324-1.
2. Add design sources: all .v files in rtl/ and all .mem files in rtl/mem/.
3. Add constraints: constraints/nexys_a7_100t.xdc.
4. Set top as the top module.
5. Generate Bitstream, then program the device as in step 1.

## 3. Simulation (needs Icarus Verilog and Python)

    python sim/run_all.py

## 4. Show the menu on the laptop

    pip install pyserial
    python tools/board_mirror.py --port COM6

Open http://127.0.0.1:8080. Use your board's COM port.

## 5. Web interface (host mode)

Backend:

    pip install -r backend/requirements.txt
    cd backend
    python -m intellicomm_backend --simulate
    python -m intellicomm_backend --port COM6

Use --simulate without a board, or --port with a board. Do not run the backend and
board_mirror.py at the same time: both need the serial port.

Frontend (second terminal):

    cd frontend
    npm install
    npm run dev

Open http://127.0.0.1:5173.

## Test results (14 December 2026)

| Part | Result |
|---|---|
| RTL testbenches | 6 of 6 pass (477 checks), lint clean |
| VGA sync testbench | pass |
| Backend | 159 tests pass |
| ML | 44 tests pass |
| Frontend | 113 tests pass, type check clean |

## Known limitation

Vivado reports that timing is not fully met inside scan_engine (host mode): the worst
slack is about -0.46 ns. The standalone, VGA and voice paths meet timing.

This is a course prototype, not a certified medical or emergency-alert device.
