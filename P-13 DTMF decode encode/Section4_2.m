%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.2 - A Scoring Function
%  Group 7
%
%  Uses: dtmfscore.m, dtmfdesign.m

%% Setup
clear; close all; clc;

fs = 8000;                                      % sampling rate (Hz)
L  = 90;                                        % BPF length (determined in 4_1)
fb = [697 770 852 941 1209 1336 1477 1633];     % 4 row tones, then 4 column tones
keys = ['1','2','3','A';
        '4','5','6','B';
        '7','8','9','C';
        '*','0','#','D'];

% Filter bank from Section 4.1: L x 8 matrix, column k = BPF centered at fb(k)
hh = dtmfdesign(fb, L, fs);

%% Part (a) - Complete dtmfscore and test it on a DTMF tone
% dtmfscore filters x[n] with one BPF and returns a 1/0 score.
% Test key "5" = row tone 770 Hz + column tone 1336 Hz, 0.20 s long
testKey = '5';
[r, c]  = find(keys == testKey);
tt = 0:1/fs:0.20;
xx = cos(2*pi*fb(r)*tt) + cos(2*pi*fb(4+c)*tt);

% Score the tone with each of the eight BPFs
sc = zeros(1, 8);
for k = 1:8
    sc(k) = dtmfscore(xx, hh(:,k));
end

fprintf('Key "%s" (%d Hz + %d Hz), L = %d\n', testKey, fb(r), fb(4+c), L);
fprintf('  BPF center (Hz): %s\n', sprintf('%6d', fb));
fprintf('  score          : %s\n', sprintf('%6d', sc));

% Confirm exactly two filters score 1 (one row, one column)
if sum(sc(1:4)) == 1 && sum(sc(5:8)) == 1
    fprintf('  -> PASS: exactly one row and one column filter detected\n\n');
else
    fprintf('  -> FAIL: expected one row and one column detection\n\n');
end

% Extra check: repeat the test for all 16 keys
fprintf('All-key check (L = %d):\n', L);
nPass = 0;
for kr = 1:4
    for kc = 1:4
        x16 = cos(2*pi*fb(kr)*tt) + cos(2*pi*fb(4+kc)*tt);
        s16 = zeros(1, 8);
        for k = 1:8
            s16(k) = dtmfscore(x16, hh(:,k));
        end
        ok = isequal(find(s16(1:4)), kr) && isequal(find(s16(5:8)), kc);
        nPass = nPass + ok;
        if ok, status = 'OK'; else, status = 'WRONG'; end
        fprintf('  key %s: scores [%s]  %s\n', keys(kr,kc), ...
                sprintf('%d ', s16), status);
    end
end
fprintf('  %d / 16 keys detected correctly\n\n', nPass);

%% Part (b) - Scoring rule: score = 1 if max|y[n]| >= 0.59
% Same steps as inside dtmfscore, written out so the max|y[n]| value behind
% each score is visible.
xs = xx*(2/max(abs(xx)));                       % scaling from part (c)
fprintf('Part (b): max|y[n]| for key "%s" vs threshold 0.59\n', testKey);
for k = 1:8
    yy   = conv(xs, hh(:,k));                   % filter with BPF k
    ymax = max(abs(yy));
    scB  = double(ymax >= 0.59);                % scoring rule
    fprintf('  %4d Hz BPF: max|y| = %.2f  ->  score %d\n', fb(k), ymax, scB);
end
fprintf('\n');

%% Part (c) - Scaling the input to [-2,+2]
% dtmfscore rescales x[n] with  xx = xx*(2/max(abs(xx)))  so the result does
% not depend on how loud the input tone is.
xLoud = 5*xx;                                   % same key, 5x louder
xLoudScaled = xLoud*(2/max(abs(xLoud)));
fprintf('Part (c): input scaling (key "%s" played 5x louder)\n', testKey);
fprintf('  before scaling: max|x[n]| = %.2f\n', max(abs(xLoud)));
fprintf('  after scaling:  max|x[n]| = %.2f\n', max(abs(xLoudScaled)));

% Same key at very different amplitudes gives the same scores
for gain = [0.1 1 10]
    scC = zeros(1, 8);
    for k = 1:8
        scC(k) = dtmfscore(gain*xx, hh(:,k));
    end
    fprintf('  input x %5.1f: scores [%s]\n', gain, sprintf('%d ', scC));
end

%% Part (d) - Why max|H(e^jw)| must equal one
% Scaling x[n] to [-2,+2] makes each of the two sinusoids in a DTMF tone
% have amplitude of about 1. Because every BPF is scaled so its peak gain
% max|H(e^jw)| = 1, a sinusoid at a filter's center frequency comes out with
% amplitude of about 1, while tones at the other DTMF frequencies are
% attenuated well below that. The output level is therefore predictable and
% the same for every filter in the bank, so a single fixed threshold (0.59)
% separates "tone present" from "tone absent" for all eight filters. If the
% filters had different, unnormalized gains, the threshold would have to be
% chosen separately for each one.

%% Part (e) - Debug plots of the filtered output
% Plot the first 500 points of y[n] for all eight BPFs for key "5".
% The 770 Hz and 1336 Hz filters are matched; the other six are mismatched.
% Left column = row-tone filters, right column = column-tone filters.
figure('Name', 'Section 4.2(e) - BPF outputs for key 5');
for k = 1:8
    if k <= 4
        subplot(4, 2, 2*k - 1);
    else
        subplot(4, 2, 2*(k - 4));
    end
    dtmfscore(xx, hh(:,k), true);               % plots y[n] with the +/-0.59 lines
    if sc(k)
        tag = 'MATCHED';
    else
        tag = 'mismatched';
    end
    oldTitle = get(get(gca, 'Title'), 'String');
    title({sprintf('%d Hz BPF (%s)', fb(k), tag), oldTitle}, 'FontSize', 8);
end
sgtitle(sprintf('Section 4.2(e): BPF outputs for key "%s", L = %d', testKey, L));
