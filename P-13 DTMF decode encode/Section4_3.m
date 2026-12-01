%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.3 - DTMF Decode Function
%  Group 7
%
%  Uses: dtmfrun.m, dtmfdesign.m, dtmfscore.m,
%        dtmfcut.m (from DTMFdecodeLab.zip)

%% Setup
clear; close all; clc;

fs = 8000;                                      % sampling rate (Hz)
L  = 90;                                        % BPF length (determined in 4_1)
fb = [697 770 852 941 1209 1336 1477 1633];     % 4 row tones, then 4 column tones
keys = ['1','2','3','A';
        '4','5','6','B';
        '7','8','9','C';
        '*','0','#','D'];

%% Test decoding of a short key sequence
% TODO: Build or load a short DTMF test signal
key_input = input('Enter the keys to dial: ', 's');
xx = dtmfdial(key_input, fs, fb, keys);

% TODO: Run dtmfrun and check the decoded keys
decoded_keys = dtmfrun(xx, L, fs);

%% Test error handling
% dtmfrun returns -1 for any tone where it did not find exactly one row
% frequency and one column frequency (too many / too few scored as 1)

% dtmfcut should find one tone per key dialed
if length(decoded_keys) ~= length(key_input)
    error('Decode error: dialed %d keys but dtmfrun returned %d', ...
          length(key_input), length(decoded_keys));
end

% Tones that could not be decoded
errors = find(decoded_keys == -1);
if ~isempty(errors)
    error('Decode error at key position(s) %s of "%s" (could not decode ''%s'')', ...
          strjoin(string(errors), ', '), key_input, key_input(errors));
end

% Tones that decoded to the wrong key
wrong = find(char(decoded_keys) ~= key_input);
if ~isempty(wrong)
    error('Decode error at key position(s) %s: dialed ''%s'' but decoded ''%s''', ...
          strjoin(string(wrong), ', '), key_input(wrong), char(decoded_keys(wrong)));
end

fprintf('Dialed:  %s\nDecoded: %s\n', key_input, char(decoded_keys));