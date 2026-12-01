%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.1 - Simple Bandpass Filter Design
%  Group 7
%
%  Uses: dtmfdesign.m

%% Setup
clear; 
close all; 
clc

fs = 8000; % Hz
% 8 centering frequencies for the passband filters
fb = [697, 770, 852, 941, 1209, 1336, 1477, 1633]; % Hz
%% Part (a) - Strategy for picking beta
% Numerical approach used (implemented in dtmfdesign.m)

%% Part (b) - Complete dtmfdesign.m
% Implemented in dtmfdesign.m (returns L x 8 matrix of BPFs)

%% Part (d) - Filter bank with L = 40
BPFs_40 = dtmfdesign(fb, 40, fs);
plot_filter_bank(BPFs_40, fb, fs);

%% Part (e) - Filter bank with L = 80
BPFs_80 = dtmfdesign(fb, 80, fs);
plot_filter_bank(BPFs_80, fb, fs);
% The passband for L=80 is narrower than L=40 alluding to the inverse relationship
% between passband width and L. 

BPFs_90 = dtmfdesign(fb, 90, fs);
plot_filter_bank(BPFs_90, fb, fs);

%% Parts (c) & (f) - Minimum L that meets the specifications
% Specs: passband (|H| >= 0.707) contains only one DTMF frequency,
%        all other DTMF frequencies lie in the stopband (|H| < 0.25)

% Looking at L=80 and L=40 you can see each peak is easily above the 
% passband threhold of 0.707 while every ripple is below the stopband thresold 0.25. 

% Now for verifying the minimum L we focused on 697Hz and 770Hz since those
% are the closest frequencies. For L=40 at 770Hz, 697's attentuation was
% about 0.8 which is way above the 0.25 stopband spec. For L=80 it is
% better at about 0.33 but still above the 0.25 spec. Finally, at L=90
% 697's BPF attenuation at 770Hz is about 0.22 which is within the stopband
% spec. So, L=90 is the empirically determined minimum L to pass the
% filters specs.

% For each centering frequency there is a large spike in the magnitude of
% the frequency response, this allows the full signal to pass through.
% Outside the centering frequency the magnitude sharply drops off which
% attenuates a frequency's magnitude that is outside the desired frequency. 
% This frequency response selectively lets the centering frequency through unattenuated.

% Now for the frequency that is driving the L we looked at the sidelobs
% with the largest magnitude (or least attentuation). That is the 697Hz
% BPF. you can see the sidelob is just barely below the 0.25 stopband
% threshold so any decrease to L will push that sidelobe above the stopband
% threshold.

%% Local functions
function plot_filter_bank(hh, fb, fs)
% Plot |H(e^jw)| of every BPF (each column of hh) on one figure over
% 0 <= w <= pi, and mark where the DTMF frequencies fall.
L = size(hh, 1);
N = 2048;                       % number of frequency points from 0 to pi
w_dtmf = 2*pi*fb/fs;            % DTMF frequencies in rad/sample

figure('Name', sprintf('DTMF filter bank, L = %d', L));
hold on
for k = 1:size(hh, 2)
    [H, ww] = freekz(hh(:, k), 1, N);
    % Row tones (< 1000 Hz) solid, column tones dashed, so all 8 stay
    % distinguishable (MATLAB's default colors repeat after 7 lines)
    if fb(k) < 1000, style = '-'; else, style = '--'; end
    plot(ww, abs(H), style, 'LineWidth', 1.2, 'DisplayName', sprintf('%d Hz', fb(k)));
end

% Markers at the eight DTMF frequencies (like the warm-up stem overlay)
stem(w_dtmf, ones(size(w_dtmf)), 'k.', 'DisplayName', 'DTMF frequencies');

% Spec levels from part (f): passband >= 0.707, stopband < 0.25
yline(0.707, '--', 'Passband 0.707', 'HandleVisibility', 'off');
yline(0.25, ':', 'Stopband 0.25', 'HandleVisibility', 'off');
hold off

xlim([0 pi]); ylim([0 1.1]);
grid on
xlabel('Normalized frequency \omega (rad/sample)');
ylabel('|H(e^{j\omega})|');
title(sprintf('Magnitude Response of DTMF Bandpass Filters, L = %d, f_s = %d Hz', L, fs));
legend('Location', 'eastoutside');
end
