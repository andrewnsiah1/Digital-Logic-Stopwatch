# Digital-Logic-Stopwatch
# Digital Logic Stopwatch

A stopwatch and countdown timer written in Verilog for the Basys 3 FPGA board. Time is shown on the four-digit seven-segment display as `SS.hh` (seconds and hundredths), from `00.00` to `99.99`.

<img width="652" height="862" alt="Block diagram of the stopwatch design" src="https://github.com/user-attachments/assets/2f835908-4ff1-41ee-933f-7530da28a37a" />

## Controls

| Control | Function |
|---|---|
| Center button (BTNC) | Start or pause |
| Top button (BTNU) | Reset or load, depending on the mode |
| SW1, SW0 | Select the mode |
| SW15–SW12 | Preset tens of seconds, in binary (0–9) |
| SW11–SW8 | Preset ones of seconds, in binary (0–9) |

## Modes

| SW1 | SW0 | Mode | Reset sets the display to |
|---|---|---|---|
| down | down | Stopwatch, counts up | `00.00` |
| down | up | Timer, counts down | `99.99` |
| up | down | Stopwatch with preset, counts up | the preset, then `.00` |
| up | up | Timer with preset, counts down | the preset, then `.00` |

Counting up stops at `99.99`, and counting down stops at `00.00`.

**Example:** to count down from 25 seconds, put SW1 and SW0 up, set SW15–SW12 to `0010` and SW11–SW8 to `0101`, press reset, then press start.

## Modules

| File | Purpose |
|---|---|
| `StopwatchTimerTopMod.v` | Top module that connects the others |
| `Clock.v` | Divides the 100 MHz clock into a 10 ms tick |
| `Stopwatch.v` | Mode logic, start/pause, and the four-digit BCD counter |
| `Segment_Display.v` | Multiplexes the display and decodes each digit |
| `StopwatchTimerConstraints.xdc` | Pin assignments |
| `StopwatchTimerTopMod.bit` | Prebuilt bitstream |

## Running it

To use the prebuilt bitstream, connect the board, open Vivado's Hardware Manager and program the device with `StopwatchTimerTopMod.bit`.

To build from source:

1. Create a Vivado project for the Basys 3 (`xc7a35tcpg236-1`).
2. Add the four `.v` files and the `.xdc` file.
3. Set `StopwatchTimerTopMod` as the top module.
4. Generate the bitstream and program the board.

## Limitations

- The buttons are not debounced or synchronized, so a press may occasionally register more than once.
- Press reset after changing modes to load the correct starting value.
- A preset digit above 9 is invalid and may show as blank or count incorrectly.<img width="652" height="862" alt="andrewnsiah1-digital-logic-stopwatch-diagram" src="https://github.com/user-attachments/assets/2f835908-4ff1-41ee-933f-7530da28a37a" />

