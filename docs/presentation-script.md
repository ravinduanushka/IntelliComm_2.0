# IntelliComm 2.0: presentation script and speaker notes

Module: EC5202 Digital System Design with HDL
Length: about 3 minutes 45 seconds, plus the demo video. 13 slides.
Three speakers, about 75 seconds each. Read the notes in your own words; do not read the slide text word for word.

Project aim: a standalone FPGA-based assistive communication device for people who have difficulty communicating through normal speech or have limited motor abilities. The user selects common words and phrases with large physical buttons and/or a single accessible switch. The FPGA processes the input, manages the interface and shows the selected message on a display. Audio is an optional extension.

---

## Member 1: Slides 1 to 4 (about 75 seconds)

### Slide 1: Title (10 s)
"Good morning. We are group [number]. Our project is IntelliComm 2.0, a standalone FPGA-based assistive communication device, for EC5202 Digital System Design with HDL."

### Slide 2: Purpose (20 s)
"Some people have difficulty with normal speech, or have limited motor ability. They need a simple way to say what they need. Our device lets them choose from 24 ready-made messages using large physical buttons. The FPGA shows the selected message on a display. As an extra, it also speaks it aloud."

### Slide 3: Problem and goals (15 s)
"Our aim is a standalone device with large buttons and a single accessible switch. The FPGA processes the input, manages the interface and shows the message on a display. Audio is an optional extension."

### Slide 4: Architecture (30 s)
"In standalone mode, debounced buttons feed a state machine and a message memory. The result drives the LEDs, the 7-segment display, the VGA display and the voice player. In host mode, a PC connects over UART for a web interface and single-switch scanning."

---

## Member 2: Slides 5 to 8 (about 75 seconds, plus the video)

### Slide 5: Tools (15 s)
"We wrote the design in Verilog and built it with Vivado 2026.2 for the Nexys A7-100T board. Here our board is connected in Hardware Manager."

### Slide 6: Controls and menu (20 s)
"There are 24 messages in 4 categories: Basic, Needs, Health and Emergency. Up and down move the highlight, the centre button confirms, and the right button is the emergency button."

### Slide 7: Outputs (20 s)
"The VGA display turns red in an emergency. The board also speaks 28 voice clips through the audio jack. The 7-segment display shows the message number, and a laptop page mirrors the menu."

### Slide 8: Live demo (20 s plus the video)
"Now a short demo." (Play the video, then return to the slides.) "You saw browsing, confirming, and the emergency button."

---

## Member 3: Slides 9 to 13 (about 75 seconds)

### Slide 9: Advantages (15 s)
"It needs no PC in standalone mode, gives an SOS with one press, and uses only 0.15 watts."

### Slide 10: FPGA resource use (20 s)
"The design uses only 2.80 percent of the chip's LUTs. Block RAM is 24.07 percent, because the voice audio is stored there."

### Slide 11: Verification (20 s)
"All 477 simulation checks pass. To be honest, in PC mode 0.97 percent of timing endpoints fail, all inside the scan engine. Standalone mode meets timing, and it works on the real board."

### Slide 12: Status and next steps (15 s)
"Next, we will fix that timing, test the louder voice, and run a user study."

### Slide 13: Thank you (5 s)
"Thank you for listening."

---

## If you need to change the time

- Shorter than 3:45: on slides 9 and 12, show the slide and say only one sentence.
- Longer demo video: shorten Member 2's slide 6 part.
- Practise once with a timer, because speaking speed changes the total.

## Numbers you can quote (all measured)

- Messages: 24 in 4 categories of 6 (25 percent each). Voice clips: 28, 15.8 s in total.
- Resources: LUT 2.80 percent, registers 1.31 percent, slices 4.49 percent, block RAM 24.07 percent, IO 27.62 percent, DSP 0 percent. Estimated power 0.150 W.
- Tests: 6 testbenches, 477 checks, all pass.
- Timing: 49 of 5,039 endpoints fail in PC mode (0.97 percent), worst slack minus 0.462 ns, all inside the scan engine.
- Word prediction: top-1 29.5 percent on synthetic data only, not real users.
