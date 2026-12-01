function keys = dtmfrun(xx, L, fs)
%DTMFRUN    keys = dtmfrun(xx,L,fs)
%    returns the list of key names found in xx.
%    keys = array of characters, i.e., the decoded key names
%      xx = DTMF waveform
%       L = filter length
%      fs = sampling freq

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.3 - DTMF Decode Function
%  Group 7
%
%  Calls: dtmfdesign.m, dtmfscore.m,
%         dtmfcut.m (provided in DTMFdecodeLab.zip)

% TODO: Define center_freqs (the eight DTMF frequencies)
% TODO: Design the filter bank: hh = L x 8 matrix from dtmfdesign
% TODO: Find start/stop of each tone burst with dtmfcut
% TODO: Initialize keys
% TODO: For each segment:
%         - extract one DTMF tone (x_seg)
%         - score it with all eight BPFs using dtmfscore
%         - if exactly one row and one column score 1, look up the key
%         - otherwise append an error indicator (e.g., -1)
%       (use logicals / find instead of many if statements)
