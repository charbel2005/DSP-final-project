# ECE 5530 — Digital Signal Processing, Final Project
 
**Group 7 · Fall 2026 · University of Utah**
Karsten Hymas · Connor Stevens · Charbel Salloum · Zachary Daniels
 
Two topics:
 
- **Lab S-6 — FIR Filter Design.** Lowpass FIR filters designed by windowing
  the ideal sinc; passband/stopband edge measurements; the transition-width
  rule Δω = C/L and a filter designed to meet a given specification.
- **Lab P-13 — DTMF Encode/Decode.** A bandpass filter bank that detects
  touch-tone pairs, scores the filter outputs, and decodes telephone numbers.
## Contents
 
```
LabS-6_Exercise2.1/    Two lowpass filters; passband & stopband edges
LabS-6_Exercise2.2/    Transition zone; the Δω = C/L rule
LabS-6_Exercise2.3/    FIR filter designed to meet a given spec
LabP-13_Exercise4/     DTMF encoding and decoding (sections 4.1 – 4.4)
poster/                Poster (.pptx and .pdf) and its figures
```
 
Each exercise folder contains `main.m`, any helper functions it calls, and
`html/main.html` — the published report with code, comments, Command Window
output, and figures inline.
 
## Requirements
 
MATLAB R20XXx or newer with the Signal Processing Toolbox, needed for `freqz`
and `hamming` (both named directly in the lab handout). `freekz.m` from the
*SP-First* toolbox is a drop-in substitute for `freqz` if the toolbox is
unavailable.
 
Nothing needs to be added to the MATLAB path. Every function a script calls is
in the same folder as that script.
 
## Running the code
 
From MATLAB, `cd` into an exercise folder and run `main`:
 
```matlab
cd LabS-6_Exercise2.1
main
```
 
Repeat for `LabS-6_Exercise2.2`, `LabS-6_Exercise2.3`, and
`LabP-13_Exercise4`. Each script runs start to finish from a clean workspace
with no user input, prints its answers to the Command Window, and opens its
figures.
 
The three S-6 exercises finish in under a second each. `LabP-13_Exercise4`
takes about XX s and plays audio through `soundsc`.
 
