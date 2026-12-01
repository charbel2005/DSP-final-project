%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.1 - Simple Bandpass Filter Design
%  Group 7
%
%  Uses: dtmfdesign.m

%% Setup
% TODO: Clear workspace / close figures
% TODO: Define fs = 8000 Hz and the eight DTMF center frequencies
%       (697, 770, 852, 941, 1209, 1336, 1477, 1633 Hz)

%% Part (a) - Strategy for picking beta
% TODO: Mathematical approach - closed-form beta from H(e^jw)
% TODO: Numerical approach - measure unscaled peak with freqz, scale to one

%% Part (b) - Complete dtmfdesign.m
% TODO: Implement in dtmfdesign.m (returns L x 8 matrix of BPFs)

%% Part (d) - Filter bank with L = 40
% TODO: Design the eight scaled BPFs with L = 40, fs = 8000
% TODO: Plot all eight |H(e^jw)| on one plot over 0 <= w <= pi
% TODO: Mark the eight DTMF frequencies on the plot (hold on + markers)
% TODO: Label axes and add a title

%% Part (e) - Filter bank with L = 80
% TODO: Repeat Part (d) with L = 80
% TODO: Compare passband widths with the L = 40 case (inverse with L?)

%% Parts (c) & (f) - Minimum L that meets the specifications
% Specs: passband (|H| >= 0.707) contains only one DTMF frequency,
%        all other DTMF frequencies lie in the stopband (|H| < 0.25)
% TODO: Determine the minimum L empirically
% TODO: Zoom in on the DTMF frequency region and comment on selectivity
% TODO: Identify which center frequency drives the choice of L
