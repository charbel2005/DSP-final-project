function hh = dtmfdesign(fb, L, fs)
%DTMFDESIGN
%   hh = dtmfdesign(fb, L, fs)
%       returns a matrix (L by length(fb)) where each column contains
%       the impulse response of a BPF, one for each frequency in fb
%     fb = vector of center frequencies
%      L = length of FIR bandpass filters
%     fs = sampling freq
%
%   Each BPF must be scaled so that its frequency response has a
%   maximum magnitude equal to one.

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.1 - Simple Bandpass Filter Design
%  Group 7

% TODO: Build each column as h[n] = beta*cos(2*pi*fb*n/fs), 0 <= n <= L-1
% TODO: Choose beta for each filter so that max|H(e^jw)| = 1 (Part 4.1(a))
% TODO: Return hh as an L x length(fb) matrix (L x 8 for the DTMF bank)
