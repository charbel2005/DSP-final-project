%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.2 - A Scoring Function
%  Group 7
%
%  Uses: dtmfscore.m, dtmfdesign.m

%% Setup
% TODO: Clear workspace / close figures
% TODO: Define fs = 8000 Hz, chosen L, and the eight DTMF center frequencies

%% Parts (a)-(c) - Test dtmfscore on a single DTMF tone
% TODO: Create a short test tone (one key = sum of row + column sinusoids)
% TODO: Design the filter bank with dtmfdesign
% TODO: Score the tone with each of the eight BPFs
% TODO: Confirm exactly two filters score 1 (one row, one column)

%% Part (d) - Why max|H(e^jw)| must equal one
% TODO: Explanation for report (known gain through BPF -> predictable output)

%% Part (e) - Debug plots of the filtered output
% TODO: Plot first 200-500 points of y[n] for a matched filter
% TODO: Plot first 200-500 points of y[n] for a mismatched filter
% TODO: Label axes and add titles
