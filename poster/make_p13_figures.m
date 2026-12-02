%% P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Poster figures - exports the P-13 figures used on the poster as PNGs
%  Group 7
%
%  Each figure is sized (in inches) to its box on the 48 x 36 in poster and
%  uses Times New Roman to match the poster text.
%
%  Uses: dtmfdial.m, dtmfdesign.m, dtmfscore.m, dtmfrun.m (P-13 folder),
%        dtmfcut.m, plotspec.m, freekz.m (SP First toolbox)
%  Output: poster/figures/*.png (300 dpi) and the telephone-number results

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

set(groot, 'defaultAxesFontName', 'Times New Roman', ...
           'defaultTextFontName', 'Times New Roman', ...
           'defaultAxesFontSize', 20, 'defaultTextFontSize', 20, ...
           'defaultLineLineWidth', 2);

%% Figure: spectrogram of a short key sequence (Introduction, 5.6 x 3.75 in)
% Keys 1, 5, 9, D step through every row tone and every column tone
intro = '159D';
xi = dtmfdial(intro, fs);
f = new_fig(5.6, 3.75);
plotspec(xi, fs, 256);
colormap(jet);
ylim([550 1850]);
hold on
for k = 1:8
    plot(xlim, [fb(k) fb(k)], 'w:', 'LineWidth', 1);
end
for n = 1:length(intro)                         % each key = 0.20 s tone + 0.05 s gap
    text((n-1)*0.25 + 0.10, 1770, intro(n), 'Color', 'w', 'FontWeight', 'bold', ...
         'HorizontalAlignment', 'center', 'FontSize', 22);
end
hold off
xlabel('Time (s)'); ylabel('Frequency (Hz)');
save_fig(f, outDir, 'p13_intro_spectrogram.png');

%% Figure 1: bank of eight bandpass filters (Method: bandpass filter bank, 14.2 x 3.95 in)
hh = dtmfdesign(fb, L, fs);
f = new_fig(14.2, 3.95);
hold on
for k = 1:8
    [H, w] = freekz(hh(:, k), 1, N);
    if k <= 4, st = '-'; else, st = '--'; end  % row tones solid, column tones dashed
    plot(w*fs/(2*pi), abs(H), st);
end
xline(fb, 'k:', 'LineWidth', 1);
yline(0.707, 'k--', 'LineWidth', 1);
yline(0.25,  'k:',  'LineWidth', 1);
% Spec labels sit in the gap between the row and column tone groups
text(995, 0.707, 'passband 0.707', 'VerticalAlignment', 'bottom', 'FontSize', 16, ...
     'BackgroundColor', 'w', 'Margin', 1);
text(995, 0.25,  'stopband 0.25',  'VerticalAlignment', 'bottom', 'FontSize', 16, ...
     'BackgroundColor', 'w', 'Margin', 1);
hold off
xlim([550 1800]); ylim([0 1.1]); xticks(fb); grid on
xlabel('Frequency (Hz)'); ylabel('|H|');
save_fig(f, outDir, 'p13_filter_bank.png');

%% Figure 3: filter output and score for key "5" (Method: scoring, 14.2 x 3.65 in)
x5 = dtmfdial('5', fs);
x5 = x5(1:round(0.20*fs));                      % key "5" tone only (770 + 1336 Hz)
xs = x5*(2/max(abs(x5)));                       % same scaling as dtmfscore
f = new_fig(14.2, 3.65);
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
    title(sprintf('%d Hz filter: max|y| = %.2f \\rightarrow score %d', ...
          fb(pick(i)), max(abs(y)), sc), 'FontSize', 20);
end
save_fig(f, outDir, 'p13_scoring.png');

%% Figure 5: decoder output for the required number (Results, 14.2 x 3.5 in)
% Letters come from dtmfrun's output, placed over the segments dtmfcut found
xx = dtmfdial(number, fs);
decoded = dtmfrun(xx, L, fs);
[nstart, nstop] = dtmfcut(xx, fs);
f = new_fig(14.2, 3.5);
plotspec(xx, fs, 512);
colormap(jet);
ylim([550 1800]);
hold on
for k = 1:8
    plot(xlim, [fb(k) fb(k)], 'w:', 'LineWidth', 1);
end
for n = 1:length(nstart)
    text((nstart(n) + nstop(n))/2/fs, 1720, char(decoded(n)), 'Color', 'w', ...
         'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'FontSize', 22);
end
hold off
xlabel('Time (s)'); ylabel('Frequency (Hz)');
save_fig(f, outDir, 'p13_decoder_output.png');

%% Extra (not on the poster): choosing L, too short vs. minimum
f = new_fig(10, 6.5);
Ls = [40 L_min];
for i = 1:2
    subplot(2, 1, i); hold on
    hL = dtmfdesign(fb, Ls(i), fs);
    for k = 1:4                                 % row-tone filters only
        [H, w] = freekz(hL(:, k), 1, N);
        plot(w*fs/(2*pi), abs(H));
    end
    xline(fb(1:4), 'k:', 'LineWidth', 1);
    yline(0.25, 'k:', 'stopband 0.25', 'LineWidth', 1, 'FontSize', 16, ...
          'FontName', 'Times New Roman', 'LabelHorizontalAlignment', 'left');
    leak = abs(freekz(hL(:, 1), 1, 2*pi*fb(2)/fs));   % 697 Hz filter at 770 Hz
    plot(fb(2), leak, 'ko', 'MarkerFaceColor', 'r', 'MarkerSize', 10);
    text(fb(2) + 15, leak + 0.12, sprintf('697 Hz filter passes 770 Hz at %.2f', leak), ...
         'FontSize', 18, 'BackgroundColor', 'w', 'EdgeColor', 'k', 'Margin', 3);
    hold off
    xlim([620 1020]); ylim([0 1.1]); xticks(fb(1:4)); grid on
    ylabel('|H|');
    if leak < 0.25, verdict = 'meets spec'; else, verdict = 'fails spec'; end
    title(sprintf('L = %d: %s', Ls(i), verdict));
end
xlabel('Frequency (Hz)');
save_fig(f, outDir, 'p13_choosing_L.png');

%% Telephone-number results for the poster table (Results: 4.4)
rng(7);
K = '0123456789ABCD*#';
tests = {number, L; 'ABCD*#0123456789', L; K(randi(16, 1, 22)), L; number, 40};
fprintf('\nTelephone-number results:\n');
for t = 1:size(tests, 1)
    keysIn = tests{t, 1};  Lt = tests{t, 2};
    out = dtmfrun(dtmfdial(keysIn, fs), Lt, fs);
    nErr = sum(double(out) == -1);
    if ischar(out), shown = out; else, shown = sprintf('%d errors (-1)', nErr); end
    fprintf('  L=%3d | %-22s | %-22s | correct=%d\n', Lt, keysIn, shown, isequal(out, keysIn));
end

%% Local functions
function f = new_fig(w, h)
% Figure sized in inches to match its box on the poster
f = figure('Units', 'inches', 'Position', [1 1 w h], 'Color', 'w');
end

function save_fig(f, outDir, name)
exportgraphics(f, fullfile(outDir, name), 'Resolution', 300);
fprintf('saved %s\n', name);
end
