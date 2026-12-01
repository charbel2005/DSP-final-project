%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.4 - Telephone Numbers
%  Group 7
%
%  Uses: dtmfdial.m, dtmfrun.m, dtmfdesign.m,
%        dtmfscore.m, dtmfcut.m (from DTMFdecodeLab.zip)

%% Setup
% DONE: Clear workspace / close figures
% TODO: Make sure dtmfcut.m (from DTMFdecodeLab.zip) is in this folder
% TODO: Define fs = 8000 Hz and chosen L
clear; close all; clc;

fs = 8000;                                      % sampling rate (Hz)
L  = 111;
fb = [697 770 852 941 1209 1336 1477 1633];     % 4 row tones, then 4 column tones
keys = ['1','2','3','A';
    '4','5','6','B';
    '7','8','9','C';
    '*','0','#','D'];

%% Full system test (lab Fig. 8)
% TODO: Dial 'ABCD*#0123456789' with dtmfdial and play with soundsc
% TODO: Decode with dtmfrun and confirm output matches

xx = dtmfdial('ABCD*#0123456789', fs,fb, keys);
soundsc(xx, fs);
decodedFull = dtmfrun(xx, L, fs);
fprintf('Dialing sequence... %s\n', 'ABCD*#0123456789');
fprintf('Decoded sequence: %s\n', decodedFull);
result('ABCD*#0123456789', decodedFull)
waitForNext(xx, fs);

%% Random digits test
% TODO: Dial random keys, decode with dtmfrun, and compare
rng('shuffle');                                 % new seed from the clock each run
s = rng;                                        % save the seed so a run can be repeated
randomKeys = keys(randi(numel(keys), 1, 10));   % 10 keys picked from the 4x4 keypad
randomSignal = dtmfdial(randomKeys, fs, fb, keys);
soundsc(randomSignal, fs);
decodedRandom = dtmfrun(randomSignal, L, fs);
fprintf('Dialing Random Input... %s\n', randomKeys);
fprintf('Decoded Random Input: %s\n', decodedRandom);
result(randomKeys, decodedRandom)
waitForNext(randomSignal, fs);

%% Required phone number: 407*89132#BADC
% TODO: Dial with dtmfdial, decode with dtmfrun, and show the result
requiredNumber = '407*89132#BADC';
requiredSignal = dtmfdial(requiredNumber, fs, fb, keys);
soundsc(requiredSignal, fs);
decodedRequired = dtmfrun(requiredSignal, L, fs);
fprintf('Dialing Required Input... %s\n', requiredNumber);
fprintf('Decoded Required Input: %s\n', decodedRequired);
result(requiredNumber, decodedRequired);
waitForNext(requiredSignal, fs);

%% Spectrogram
% Spectrogram of the dialed required number using plotspec (SP First toolbox).
% plotspec(xx, fs, Lsect) cuts the signal into sections of Lsect samples
% (50% overlap), applies a Hann window, takes the FFT of each section, and
% draws the magnitudes as an image: time across, frequency up.

figure('Name', 'Section 4.4 - Spectrogram');
plotspec(requiredSignal, fs, 512);              % 512-sample sections (64 ms)
colormap(jet);                                  % replace plotspec's grayscale: blue = weak, red = strong
cb = colorbar; ylabel(cb, 'Magnitude');
ylim([500 1800]);                               % zoom in on the DTMF band
xlabel('Time (s)'); ylabel('Frequency (Hz)');
title(sprintf('Spectrogram of dialed number %s', requiredNumber));

% Dotted lines at the 8 DTMF frequencies, which are also the y-axis ticks
hold on;
tLim = xlim;
for k = 1:8
    plot(tLim, [fb(k) fb(k)], 'w:', 'LineWidth', 0.5);
end
yticks(fb);

% Label each tone pair with its key (each key = 0.20 s tone + 0.05 s silence)
for n = 1:length(requiredNumber)
    tMid = (n-1)*0.25 + 0.10;                   % middle of key n's tone
    text(tMid, 1750, requiredNumber(n), 'Color', 'w', 'FontWeight', 'bold', ...
         'HorizontalAlignment', 'center');
end
hold off;

%% Functions
function result(dial, decode)
if isequal(dial, decode)
    fprintf('Decode: PASS\n\n');
else
    fprintf('Decode: FAIL\n\n');
end
end

function waitForNext(signal, fs)
% Let the current sound finish playing, then wait for Enter
pause(length(signal)/fs);
input('Press Enter to continue...', 's');
fprintf('\n');
end