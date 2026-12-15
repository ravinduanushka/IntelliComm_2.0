
## ============================================================================
## INTELLICOMM 2.0 - FPGA CONSTRAINTS FILE
## Board : Nexys A7-100T (XC7A100T-CSG324)
## Top module : top
##
## PURPOSE:
## This file connects the logical signals defined in Verilog RTL
## to the physical pins available on the Nexys A7 FPGA board.
##
## IMPORTANT:
## PACKAGE_PIN  = Physical FPGA pin.
## IOSTANDARD   = Electrical voltage/logic standard.
## get_ports    = Selects the signal name defined in the top Verilog module.
##
## Verify pin assignments against the correct board revision before programming.
## ============================================================================


## ============================================================================
## 1. FPGA CONFIGURATION SETTINGS
## ============================================================================

## CFGBVS:
## Defines the configuration bank voltage selection.
## VCCO means the configuration bank voltage is determined by its VCCO supply.

set_property CFGBVS VCCO [current_design]

## CONFIG_VOLTAGE:
## Specifies the FPGA configuration voltage as 3.3V.

set_property CONFIG_VOLTAGE 3.3 [current_design]


## ============================================================================
## 2. SYSTEM CLOCK - 100 MHz
## ============================================================================

## CLK100MHZ:
## The main clock signal provided by the Nexys A7 board.
## This clock drives the sequential logic of the FPGA design.
## Frequency = 100 MHz.
## Clock period = 10 ns.
## One clock cycle takes 10 nanoseconds.

set_property -dict { PACKAGE_PIN E3 IOSTANDARD LVCMOS33 } [get_ports { CLK100MHZ }]

## create_clock:
## Informs Vivado about the incoming clock signal.
##
## -name sys_clk_pin : Clock name.
## -period 10.00    : Clock period is 10 ns.
## -waveform {0 5}  : Clock is HIGH from 0 ns to 5 ns
##                    and LOW from 5 ns to 10 ns.
##
## This information is used for timing analysis and optimization.

create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports { CLK100MHZ }]


## ============================================================================
## 3. RESET BUTTON
## ============================================================================

## CPU_RESETN:
## Physical reset button on the Nexys A7 board.
## Active LOW: pressing the reset button makes the signal 0.
## Releasing the button makes the signal 1.
##
## This signal resets the FPGA system.
## The RTL synchronizes this external reset before using it internally.

set_property -dict { PACKAGE_PIN C12 IOSTANDARD LVCMOS33 } [get_ports { CPU_RESETN }]


## ============================================================================
## 4. ON-BOARD PUSH BUTTONS
## ============================================================================
##
## The Nexys A7 board provides five push buttons.
## These buttons are used to navigate and control the communication system.
##
## All buttons are ACTIVE HIGH:
## Pressed  = 1
## Released = 0
##
## Button functions in STANDALONE MODE:
## BTNU = Move UP
## BTND = Move DOWN
## BTNC = SELECT
## BTNL = BACK
## BTNR = EMERGENCY
##
## Button functions in HOST MODE:
## BTND = Next item
## BTNU = Previous item
## BTNC = Select / short-press action
## BTNL = Back / long-press action
## BTNR = Emergency
##
## The RTL debounces these physical button signals.

set_property -dict { PACKAGE_PIN N17 IOSTANDARD LVCMOS33 } [get_ports { BTNC }] ;# BTNC: Centre button - Select
set_property -dict { PACKAGE_PIN M18 IOSTANDARD LVCMOS33 } [get_ports { BTNU }] ;# BTNU: Up button - Previous / Up
set_property -dict { PACKAGE_PIN P17 IOSTANDARD LVCMOS33 } [get_ports { BTNL }] ;# BTNL: Left button - Back
set_property -dict { PACKAGE_PIN M17 IOSTANDARD LVCMOS33 } [get_ports { BTNR }] ;# BTNR: Right button - Emergency
set_property -dict { PACKAGE_PIN P18 IOSTANDARD LVCMOS33 } [get_ports { BTND }] ;# BTND: Down button - Next / Down


## ============================================================================
## 5. ON-BOARD LEDs - 16 STATUS INDICATORS
## ============================================================================
##
## The Nexys A7 contains 16 LEDs.
## LEDs are ACTIVE HIGH:
## LED = 1 -> ON
## LED = 0 -> OFF
##
## IMPORTANT:
## The meaning of the LEDs changes according to the operating mode.
##
## ---------------------- STANDALONE MODE ----------------------
##
## LED[4:0]   = Message ID (5 bits)
## LED[6:5]   = Category ID (2 bits)
## LED[8:7]   = FSM state (2 bits)
## LED[9]     = Message confirmed
## LED[14:10] = Debounced button status:
##               [10] = BTND
##               [11] = BTNU
##               [12] = BTNC
##               [13] = BTNL
##               [14] = BTNR
## LED[15]    = Emergency active
##
## ------------------------- HOST MODE --------------------------
##
## LED[7:0]   = Current cursor index
## LED[8]     = Current level (1 = item, 0 = group)
## LED[9]     = Waiting for a new page
## LED[10]    = System paused
## LED[11]    = Page data valid
## LED[12]    = JA1 external switch is pressed
## LED[13]    = Toggles when a valid PC frame is received
## LED[14]    = Host mode active
## LED[15]    = Emergency latched
##
## These LEDs help monitor and debug the internal FPGA system.

set_property -dict { PACKAGE_PIN H17 IOSTANDARD LVCMOS33 } [get_ports { LED[0] }]  ;# LED[0]: Message ID bit 0 / Cursor index bit 0
set_property -dict { PACKAGE_PIN K15 IOSTANDARD LVCMOS33 } [get_ports { LED[1] }]  ;# LED[1]: Message ID bit 1 / Cursor index bit 1
set_property -dict { PACKAGE_PIN J13 IOSTANDARD LVCMOS33 } [get_ports { LED[2] }]  ;# LED[2]: Message ID bit 2 / Cursor index bit 2
set_property -dict { PACKAGE_PIN N14 IOSTANDARD LVCMOS33 } [get_ports { LED[3] }]  ;# LED[3]: Message ID bit 3 / Cursor index bit 3
set_property -dict { PACKAGE_PIN R18 IOSTANDARD LVCMOS33 } [get_ports { LED[4] }]  ;# LED[4]: Message ID bit 4 / Cursor index bit 4
set_property -dict { PACKAGE_PIN V17 IOSTANDARD LVCMOS33 } [get_ports { LED[5] }]  ;# LED[5]: Category ID bit 0 / Cursor index bit 5
set_property -dict { PACKAGE_PIN U17 IOSTANDARD LVCMOS33 } [get_ports { LED[6] }]  ;# LED[6]: Category ID bit 1 / Cursor index bit 6
set_property -dict { PACKAGE_PIN U16 IOSTANDARD LVCMOS33 } [get_ports { LED[7] }]  ;# LED[7]: FSM state bit 0 / Cursor index bit 7
set_property -dict { PACKAGE_PIN V16 IOSTANDARD LVCMOS33 } [get_ports { LED[8] }]  ;# LED[8]: FSM state bit 1 / Level indicator
set_property -dict { PACKAGE_PIN T15 IOSTANDARD LVCMOS33 } [get_ports { LED[9] }]  ;# LED[9]: Message confirmed / WAIT_PAGE
set_property -dict { PACKAGE_PIN U14 IOSTANDARD LVCMOS33 } [get_ports { LED[10] }] ;# LED[10]: BTND status / Paused status
set_property -dict { PACKAGE_PIN T16 IOSTANDARD LVCMOS33 } [get_ports { LED[11] }] ;# LED[11]: BTNU status / Page valid
set_property -dict { PACKAGE_PIN V15 IOSTANDARD LVCMOS33 } [get_ports { LED[12] }] ;# LED[12]: BTNC status / JA1 pressed
set_property -dict { PACKAGE_PIN V14 IOSTANDARD LVCMOS33 } [get_ports { LED[13] }] ;# LED[13]: BTNL status / PC frame indicator
set_property -dict { PACKAGE_PIN V12 IOSTANDARD LVCMOS33 } [get_ports { LED[14] }] ;# LED[14]: BTNR status / Host mode
set_property -dict { PACKAGE_PIN V11 IOSTANDARD LVCMOS33 } [get_ports { LED[15] }] ;# LED[15]: Emergency status


## ============================================================================
## 6. 7-SEGMENT DISPLAY - SEGMENT CATHODES
## ============================================================================
##
## The Nexys A7 has an 8-digit seven-segment display.
## Each digit consists of seven LED segments: A, B, C, D, E, F, G.
## An additional DP segment is used as the decimal point.
##
## SEGMENT CONNECTIONS:
##
##          A
##        -----
##     F |     | B
##       |  G  |
##        -----
##     E |     | C
##       |     |
##        -----
##          D
##
## CA = Segment A (top horizontal line)
## CB = Segment B (upper-right vertical line)
## CC = Segment C (lower-right vertical line)
## CD = Segment D (bottom horizontal line)
## CE = Segment E (lower-left vertical line)
## CF = Segment F (upper-left vertical line)
## CG = Segment G (middle horizontal line)
## DP = Decimal point
##
## These cathode signals are ACTIVE LOW:
## 0 = Segment ON
## 1 = Segment OFF
##
## Example:
## To display the number 0, segments A, B, C, D, E, F are ON
## and segment G is OFF.
##
## The RTL generates the required segment patterns.

set_property -dict { PACKAGE_PIN T10 IOSTANDARD LVCMOS33 } [get_ports { CA }] ;# CA: Segment A - Top
set_property -dict { PACKAGE_PIN R10 IOSTANDARD LVCMOS33 } [get_ports { CB }] ;# CB: Segment B - Upper right
set_property -dict { PACKAGE_PIN K16 IOSTANDARD LVCMOS33 } [get_ports { CC }] ;# CC: Segment C - Lower right
set_property -dict { PACKAGE_PIN K13 IOSTANDARD LVCMOS33 } [get_ports { CD }] ;# CD: Segment D - Bottom
set_property -dict { PACKAGE_PIN P15 IOSTANDARD LVCMOS33 } [get_ports { CE }] ;# CE: Segment E - Lower left
set_property -dict { PACKAGE_PIN T11 IOSTANDARD LVCMOS33 } [get_ports { CF }] ;# CF: Segment F - Upper left
set_property -dict { PACKAGE_PIN L18 IOSTANDARD LVCMOS33 } [get_ports { CG }] ;# CG: Segment G - Middle
set_property -dict { PACKAGE_PIN H15 IOSTANDARD LVCMOS33 } [get_ports { DP }] ;# DP: Decimal point


## ============================================================================
## 7. 7-SEGMENT DISPLAY - DIGIT ANODES
## ============================================================================
##
## The display has eight separate digits.
## AN[7:0] selects which digit is currently active.
##
## AN signals are ACTIVE LOW:
## 0 = Corresponding digit enabled
## 1 = Corresponding digit disabled
##
## The FPGA uses multiplexing:
## It rapidly enables one digit at a time while changing the segment pattern.
## This makes all eight digits appear to be ON simultaneously.
##
## PROJECT DISPLAY BEHAVIOUR (from top.v):
##
## STANDALONE MODE:
## Digit 3 = FSM state
## Digit 2 = Blank
## Digits 1 and 0 = Message ID (00-23)
##
## HOST MODE:
## Digit 3 = Level (0 = group, 1 = item)
## Decimal point of digit 3 is ON
## Digits 2, 1, 0 = Cursor index (000-255)
## If no page is available, "---" is displayed.
##
## AN[0] to AN[7] select the physical display digits.
## AN[0] is the rightmost digit and AN[7] is the leftmost digit
## on the Nexys A7 display.

set_property -dict { PACKAGE_PIN J17 IOSTANDARD LVCMOS33 } [get_ports { AN[0] }] ;# AN[0]: Enable digit 0 - Rightmost digit
set_property -dict { PACKAGE_PIN J18 IOSTANDARD LVCMOS33 } [get_ports { AN[1] }] ;# AN[1]: Enable digit 1
set_property -dict { PACKAGE_PIN T9  IOSTANDARD LVCMOS33 } [get_ports { AN[2] }] ;# AN[2]: Enable digit 2
set_property -dict { PACKAGE_PIN J14 IOSTANDARD LVCMOS33 } [get_ports { AN[3] }] ;# AN[3]: Enable digit 3
set_property -dict { PACKAGE_PIN P14 IOSTANDARD LVCMOS33 } [get_ports { AN[4] }] ;# AN[4]: Enable digit 4
set_property -dict { PACKAGE_PIN T14 IOSTANDARD LVCMOS33 } [get_ports { AN[5] }] ;# AN[5]: Enable digit 5
set_property -dict { PACKAGE_PIN K2  IOSTANDARD LVCMOS33 } [get_ports { AN[6] }] ;# AN[6]: Enable digit 6
set_property -dict { PACKAGE_PIN U13 IOSTANDARD LVCMOS33 } [get_ports { AN[7] }] ;# AN[7]: Enable digit 7 - Leftmost digit


## ============================================================================
## 8. USB-UART COMMUNICATION
## ============================================================================
##
## UART = Universal Asynchronous Receiver/Transmitter.
##
## It provides serial communication between the PC and FPGA.
##
## DATA FLOW:
## PC Python Backend -> UART_TXD_IN -> FPGA
## FPGA -> UART_RXD_OUT -> PC Python Backend
##
## UART_TXD_IN:
## Receives serial data sent from the PC to the FPGA.
##
## UART_RXD_OUT:
## Transmits serial data from the FPGA to the PC.
##
## Communication settings:
## Baud rate = 115200 bits per second
## Data bits = 8
## Parity = None
## Stop bits = 1
## This configuration is called 115200 8N1.
##
## The UART receiver and transmitter are implemented in RTL.

set_property -dict { PACKAGE_PIN C4 IOSTANDARD LVCMOS33 } [get_ports { UART_TXD_IN }] ;# PC -> FPGA: UART receive input
set_property -dict { PACKAGE_PIN D4 IOSTANDARD LVCMOS33 } [get_ports { UART_RXD_OUT }] ;# FPGA -> PC: UART transmit output


## ============================================================================
## 9. EXTERNAL ACCESSIBILITY SWITCH - JA1
## ============================================================================
##
## JA1 is connected to pin 1 of the Pmod JA connector.
## It allows an external accessibility switch to control the system.
##
## ACTIVE LOW:
## Switch released = 1
## Switch pressed  = 0
##
## PULLUP true:
## Enables an internal pull-up resistor.
## When the external switch is open, the signal is held HIGH.
## When the switch is pressed, it connects the signal to GND.
##
## In top.v, the signal is inverted and debounced before processing.
##
## switch_input.v classifies the press duration:
## Short press     = Select
## Long press      = Back
## Very long press = Emergency
##
## Default thresholds:
## Accept time = 100 ms
## Long press  = 1 second
## Very long   = 3 seconds

set_property -dict { PACKAGE_PIN C17 IOSTANDARD LVCMOS33 PULLUP true } [get_ports { JA1 }]


## ============================================================================
## 10. VGA CONNECTOR - RED, GREEN AND BLUE COLOUR SIGNALS
## ============================================================================
##
## VGA is used to connect the FPGA to an external monitor.
##
## RGB COLOUR SYSTEM:
## VGA_R = Red colour intensity
## VGA_G = Green colour intensity
## VGA_B = Blue colour intensity
##
## Each colour has 4 bits.
## Therefore, each colour can represent 16 intensity levels (0-15).
##
## Total colour bits = 4 + 4 + 4 = 12 bits.
##
## Bit significance:
## [0] = Least Significant Bit (LSB)
## [3] = Most Significant Bit (MSB)
##
## The RTL combines these RGB signals to generate the monitor's pixels.

## RED CHANNEL:
set_property -dict { PACKAGE_PIN A3 IOSTANDARD LVCMOS33 } [get_ports { VGA_R[0] }] ;# Red intensity bit 0 - LSB
set_property -dict { PACKAGE_PIN B4 IOSTANDARD LVCMOS33 } [get_ports { VGA_R[1] }] ;# Red intensity bit 1
set_property -dict { PACKAGE_PIN C5 IOSTANDARD LVCMOS33 } [get_ports { VGA_R[2] }] ;# Red intensity bit 2
set_property -dict { PACKAGE_PIN A4 IOSTANDARD LVCMOS33 } [get_ports { VGA_R[3] }] ;# Red intensity bit 3 - MSB

## GREEN CHANNEL:
set_property -dict { PACKAGE_PIN C6 IOSTANDARD LVCMOS33 } [get_ports { VGA_G[0] }] ;# Green intensity bit 0 - LSB
set_property -dict { PACKAGE_PIN A5 IOSTANDARD LVCMOS33 } [get_ports { VGA_G[1] }] ;# Green intensity bit 1
set_property -dict { PACKAGE_PIN B6 IOSTANDARD LVCMOS33 } [get_ports { VGA_G[2] }] ;# Green intensity bit 2
set_property -dict { PACKAGE_PIN A6 IOSTANDARD LVCMOS33 } [get_ports { VGA_G[3] }] ;# Green intensity bit 3 - MSB

## BLUE CHANNEL:
set_property -dict { PACKAGE_PIN B7 IOSTANDARD LVCMOS33 } [get_ports { VGA_B[0] }] ;# Blue intensity bit 0 - LSB
set_property -dict { PACKAGE_PIN C7 IOSTANDARD LVCMOS33 } [get_ports { VGA_B[1] }] ;# Blue intensity bit 1
set_property -dict { PACKAGE_PIN D7 IOSTANDARD LVCMOS33 } [get_ports { VGA_B[2] }] ;# Blue intensity bit 2
set_property -dict { PACKAGE_PIN D8 IOSTANDARD LVCMOS33 } [get_ports { VGA_B[3] }] ;# Blue intensity bit 3 - MSB


## ============================================================================
## 11. VGA SYNCHRONIZATION SIGNALS
## ============================================================================
##
## VGA_HS = Horizontal Synchronization.
## It tells the monitor when one horizontal line ends
## and the next horizontal line begins.
##
## VGA_VS = Vertical Synchronization.
## It tells the monitor when one complete frame ends
## and the next frame begins.
##
## These synchronization signals ensure that the image is
## displayed at the correct position on the monitor.

set_property -dict { PACKAGE_PIN B11 IOSTANDARD LVCMOS33 } [get_ports { VGA_HS }] ;# Horizontal Sync - Line synchronization
set_property -dict { PACKAGE_PIN B12 IOSTANDARD LVCMOS33 } [get_ports { VGA_VS }] ;# Vertical Sync - Frame synchronization


## VGA TIMING EXCEPTION:
## Excludes paths ending at VGA output pins from normal setup/hold timing analysis.
## This does NOT disable the VGA hardware or stop the signals.
## It is a timing-analysis constraint only.
##
## Note: This exception should be reviewed against the actual VGA output timing
## architecture and any required output-delay constraints.

set_false_path -to [get_ports { VGA_R[*] VGA_G[*] VGA_B[*] VGA_HS VGA_VS }]


## ============================================================================
## 12. AUDIO OUTPUT
## ============================================================================
##
## The FPGA provides a mono audio output.
##
## AUD_PWM:
## Pulse Width Modulation signal used to generate audio.
## The PWM waveform represents the audio signal.
##
## AUD_SD:
## Audio amplifier shutdown/enable control.
## In this project, top.v assigns AUD_SD = 1'b1 to enable the amplifier.
##
## The audio output is connected to the board's audio circuit.
## The voice_player RTL module generates the speech/audio PWM signal.

set_property -dict { PACKAGE_PIN A11 IOSTANDARD LVCMOS33 } [get_ports { AUD_PWM }] ;# Audio PWM output
set_property -dict { PACKAGE_PIN D12 IOSTANDARD LVCMOS33 } [get_ports { AUD_SD }]  ;# Audio amplifier enable


## AUDIO TIMING EXCEPTION:
## Excludes paths ending at the audio output pins from normal timing analysis.
## This does not disable audio generation.

set_false_path -to [get_ports { AUD_PWM AUD_SD }]


## ============================================================================
## 13. TIMING EXCEPTIONS - ASYNCHRONOUS INPUTS
## ============================================================================
##
## Some signals come from external physical devices:
## - CPU_RESETN  : Reset button
## - BTNC        : Centre pushbutton
## - BTNU        : Up pushbutton
## - BTNL        : Left pushbutton
## - BTNR        : Right pushbutton
## - BTND        : Down pushbutton
## - JA1         : External accessibility switch
## - UART_TXD_IN : Serial input from the PC
##
## These signals are not guaranteed to change at the same time
## as the internal 100 MHz FPGA clock.
##
## The RTL uses synchronization and/or input processing for these signals.
##
## set_false_path -from:
## Tells Vivado not to apply normal timing checks to paths
## starting from the specified external input ports.
##
## This is a timing-analysis instruction, not a hardware disconnection.

set_false_path -from [get_ports { CPU_RESETN BTNC BTNU BTNL BTNR BTND JA1 UART_TXD_IN }]


## ============================================================================
## 14. TIMING EXCEPTIONS - OUTPUT SIGNALS
## ============================================================================
##
## These outputs are connected to external devices or indicators:
##
## LED[*]       : On-board status LEDs
## CA-CG        : Seven-segment display segments
## DP           : Seven-segment decimal point
## AN[*]        : Seven-segment digit selection
## UART_RXD_OUT : Serial data output to the PC
##
## This constraint excludes paths ending at these output ports
## from normal setup/hold timing analysis.
##
## It does not disable the LEDs, display, or UART communication.
##
## Note: UART timing and external interface timing should be reviewed
## if detailed output-delay constraints are required.

set_false_path -to [get_ports { LED[*] CA CB CC CD CE CF CG DP AN[*] UART_RXD_OUT }]


## ============================================================================
## END OF INTELLICOMM 2.0 CONSTRAINTS FILE
## ============================================================================
