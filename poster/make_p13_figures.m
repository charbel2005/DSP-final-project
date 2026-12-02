%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Poster figures - exports the P-13 figures used on the poster as PNGs
%  Group 7
%
%  Uses: dtmfdial.m, dtmfdesign.m, dtmfscore.m (P-13 folder),
%        plotspec.m, freekz.m (SP First toolbox)
%  Output: poster/figures/*.png (300 dpi)

clear; close all;
here   = fileparts(mfilename('fullpath'));
addpath(fullfile(here, '..', 'P-13 DTMF decode encode'));
outDir = fullfile(here, 'figures');
if ~exist(outDir, 'dir'), mkdir(outDir); end

fs     = 8000;                                  % sampling rate (Hz)
fb     = [697 770 852 941 1209 1336 1477 1633]; % 4 row tones, then 4 column tones
L      = 90;                                    % filter length used by the decoder
L_min  = 87;                                    % minimum L that meets the specs (4.1)
number = '407*89132#BADC';                      % required phone number (4.4)
N      = 4096;                                  % frequency points for freekz

set(groot, 'defaultAxesFontSize', 18, 'defaultTextFontSize', 18, ...
           'defaultLineLineWidth', 2);

%% Figure 1 - Spectrogram of the dialed number (Introduction: DTMF signaling)
xx = dtmfdial(number, fs);
f1 = new_fig(10, 4.5);
plotspec(xx, fs, 512);                          % 512-sample sections (64 ms)
colormap(jet); cb = colorbar; ylabel(cb, 'Magnitude');
ylim([500 1800]); yticks(fb);
hold on
tl = xlim;
for k = 1:8
    plot(tl, [fb(k) fb(k)], 'w:', 'LineWidth', 1);
end
for n = 1:length(number)                        % each key = 0.20 s tone + 0.05 s gap
    text((n-1)*0.25 + 0.10, 1720, number(n), 'Color', 'w', 'FontWeight', 'bold', ...
         'HorizontalAlignment', 'center', 'FontSize', 20);
end
hold off
xlabel('Time (s)'); ylabel('Frequency (Hz)');
title(sprintf('Spectrogram of dialed number %s', number));
save_fig(f1, outDir, 'p13_spectrogram.png');

%% Figure 2 - Bank of eight bandpass filters (Method: bandpass filter bank)
hh = dtmfdesign(fb, L, fs);
f2 = new_fig(10, 4.5);
hold on
for k = 1:8
    [H, w] = freekz(hh(:, k), 1, N);
    if k <= 4, st = '-'; else, st = '--'; end  % row tones solid, column tones dashed
    plot(w*fs/(2*pi), abs(H), st);
end
xline(fb, 'k:', 'LineWidth', 1);
yline(0.707, 'k--', 'passband 0.707', 'LineWidth', 1, 'FontSize', 16);
yline(0.25,  'k:',  'stopband 0.25',  'LineWidth', 1, 'FontSize', 16);
hold off
xlim([550 1800]); ylim([0 1.1]); xticks(fb); xtickangle(45); grid on
xlabel('Frequency (Hz)'); ylabel('|H|');
title(sprintf('Eight bandpass filters, L = %d (one per DTMF tone)', L));
save_fig(f2, outDir, 'p13_filter_bank.png');

%% Figure 3 - Choosing L: too short vs. minimum (Results: DTMF decoding)
f3 = new_fig(10, 6.5);
Ls = [40 L_min];
for i = 1:2
    subplot(2, 1, i); hold on
    hL = dtmfdesign(fb, Ls(i), fs);
    for k = 1:4                                 % row-tone filters only
        [H, w] = freekz(hL(:, k), 1, N);
        plot(w*fs/(2*pi), abs(H));
    end
    xline(fb(1:4), 'k:', 'LineWidth', 1);
    yline(0.25, 'k:', 'stopband 0.25', 'LineWidth', 1, 'FontSize', 14, ...
          'LabelHorizontalAlignment', 'left');
    leak = abs(freekz(hL(:, 1), 1, 2*pi*fb(2)/fs));   % 697 Hz filter at 770 Hz
    plot(fb(2), leak, 'ko', 'MarkerFaceColor', 'r', 'MarkerSize', 10);
    text(fb(2) + 15, leak + 0.12, sprintf('697 Hz filter passes 770 Hz at %.2f', leak), ...
         'FontSize', 16, 'BackgroundColor', 'w', 'EdgeColor', 'k', 'Margin', 3);
    hold off
    xlim([620 1020]); ylim([0 1.1]); xticks(fb(1:4)); grid on
    ylabel('|H|');
    if leak < 0.25, verdict = 'meets spec'; else, verdict = 'fails spec'; end
    title(sprintf('L = %d: %s', Ls(i), verdict));
end
xlabel('Frequency (Hz)');
save_fig(f3, outDir, 'p13_choosing_L.png');

%% Figure 4 - Filter output and score for one tone (Method: scoring & decoding)
x5 = dtmfdial('5', fs);
x5 = x5(1:round(0.20*fs));                      % key "5" tone only (770 + 1336 Hz)
xs = x5*(2/max(abs(x5)));                       % same scaling as dtmfscore
f4 = new_fig(12, 4);
pick = [2 1];                                   % 770 Hz = matched, 697 Hz = not matched
for i = 1:2
    subplot(1, 2, i)
    y  = conv(xs, hh(:, pick(i)));
    sc = dtmfscore(x5, hh(:, pick(i)));
    n  = 0:499;
    plot(n/fs*1000, y(1:500)); hold on
    yline( 0.59, 'r--', 'LineWidth', 1.5);
    yline(-0.59, 'r--', 'LineWidth', 1.5);
    hold off
    ylim([-1.5 1.5]); grid on
    xlabel('Time (ms)'); ylabel('y[n]');
    title({sprintf('%d Hz filter', fb(pick(i))), ...
           sprintf('max|y| = %.2f  \\rightarrow  score %d', max(abs(y)), sc)});
end
sgtitle('Key "5" (770 Hz + 1336 Hz) through two filters, threshold 0.59', 'FontSize', 18);
save_fig(f4, outDir, 'p13_scoring.png');

%% Local functions
function f = new_fig(w, h)
% Figure sized in inches so fonts stay readable when placed on the poster
f = figure('Units', 'inches', 'Position', [1 1 w h], 'Color', 'w');
end

function save_fig(f, outDir, name)
exportgraphics(f, fullfile(outDir, name), 'Resolution', 300);
fprintf('saved %s\n', name);
end
