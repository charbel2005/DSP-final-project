%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.4 - Telephone Numbers
%  Group 7
%
%  Uses: dtmfdial.m, dtmfrun.m, dtmfdesign.m,
%        dtmfscore.m, dtmfcut.m (from DTMFdecodeLab.zip)

%% Setup
% TODO: Clear workspace / close figures
% TODO: Make sure dtmfcut.m (from DTMFdecodeLab.zip) is in this folder
% TODO: Define fs = 8000 Hz and chosen L

%% Full system test (lab Fig. 8)
% TODO: Dial 'ABCD*#0123456789' with dtmfdial and play with soundsc
% TODO: Decode with dtmfrun and confirm output matches

%% Random digits test
% TODO: Dial random keys, decode with dtmfrun, and compare

%% Required phone number: 407*89132#BADC
% TODO: Dial with dtmfdial, decode with dtmfrun, and show the result

%% Spectrogram
% TODO: Spectrogram of the dtmfdial signal showing the dual tones
% TODO: Label axes and add a title

%% Verification check (L = 111 and our chosen L)
% TODO: Confirm all numbers decode correctly for both filter lengths
