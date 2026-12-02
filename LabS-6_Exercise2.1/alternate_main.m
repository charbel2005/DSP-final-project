%%  Final Project: FIR Filter Design - Section 2.1: Design Two Lowpass Filters

% USES FILTERDESIGN MATLAB GUI

%% Setup: get the filter coefficients
% Export the filters from the filterdesign GUI (M = 30, wc = 0.4*pi), name them
% rect (Rectangular) and ham (Hamming) in the workspace before running this.

% Frequency response on a very fine grid (this is what makes zooming precise)
wc = 0.4; % cutoff, in units of pi
ww = 0 : pi/20000 : pi; % omega-hat from 0 to pi
Hr = abs(freqz(rect, 1, ww)); % |H| for rectangular  (or freekz(rect,1,ww))
Hh = abs(freqz(ham, 1, ww)); % |H| for Hamming      (or freekz(ham,1,ww))
wn = ww/pi; % x-axis in units of pi (0.37 means 0.37*pi)

% Overview plot of both filters
figure(1); clf
plot(wn, Hr, wn, Hh, 'LineWidth', 1.5); grid on
xlabel('\omega / \pi'); ylabel('|H(e^{j\omega})|')
legend('Rectangular', 'Hamming')
title('M = 30 lowpass FIR filters, \omega_c = 0.4\pi')

%% 2.1(a) For the filter obtained with the rectangular window, determine an 
% accurate measurement of the pass-band edge (wp) assuming the passband ripple 
% specification is deltap = 0.1, ie, 1 +- 0.1
dp = 0.1;

% Passband edge is the last frequency before |H| leaves the band 1 +/- dp
i  = find(abs(Hr - 1) > dp, 1) - 1;
wp_r = ww(i);

figure(2); clf
hl = plot(wn, Hr, 'LineWidth', 1.5); grid on; hold on
yline(1 + dp, 'r--', '1 + \delta_p');
yline(1 - dp, 'r--', '1 - \delta_p');
axis([0.34 0.40 0.85 1.15])                 % zoom on the passband edge
xlabel('\omega / \pi'); ylabel('|H|')
title('2.1(a) Rectangular: passband edge (\delta_p = 0.1)')
try, datatip(hl, wn(i), Hr(i)); end      % mark the edge (R2019b+)

fprintf('\n2.1(a) Rectangular  wp = %.4f rad = %.4f*pi\n', wp_r, wp_r/pi);

%% 2.1(b) For the filter obtained with the rectangular window, determine an 
% accurate measurement of the stop-band edge (ws) assuming the passband ripple 
% specification is deltap = 0.1, ie, 1 +- 0.1
ds = 0.1;

% Stopband edge is the first frequency after which |H| stays below ds up to pi
i  = find(Hr > ds, 1, 'last') + 1;
ws_r = ww(i);

figure(3); clf
hl = plot(wn, Hr, 'LineWidth', 1.5); grid on; hold on
yline(ds, 'r--', '\delta_s');
axis([0.40 0.55 0 0.15]) % zoom on the stopband edge
xlabel('\omega / \pi'); ylabel('|H|')
title('2.1(b) Rectangular: stopband edge (\delta_s = 0.1)')
try, datatip(hl, wn(i), Hr(i)); end

fprintf('2.1(b) Rectangular  ws = %.4f rad = %.4f*pi\n', ws_r, ws_r/pi);

%% 2.1(c) For the filter obtained with the Hamming window, determine an 
% accurate measurement of the pass-band edge (wp) assuming the passband ripple 
% specification is deltap = 0.01, ie, 1 +- 0.01
dp = 0.01;

i  = find(abs(Hh - 1) > dp, 1) - 1;
wp_h = ww(i);

figure(4); clf
hl = plot(wn, Hh, 'LineWidth', 1.5); grid on; hold on
yline(1 + dp, 'r--', '1 + \delta_p');
yline(1 - dp, 'r--', '1 - \delta_p');
axis([0.28 0.32 0.98 1.02]) % zoom on the passband edge
xlabel('\omega / \pi'); ylabel('|H|')
title('2.1(c) Hamming: passband edge (\delta_p = 0.01)')
try, datatip(hl, wn(i), Hh(i)); end

fprintf('2.1(c) Hamming      wp = %.4f rad = %.4f*pi\n', wp_h, wp_h/pi);

%% 2.1(d) For the filter obtained with the Hamming window, determine an 
% accurate measurement of the stop-band edge (ws) assuming the passband ripple 
% specification is deltap = 0.01, ie, 1 +- 0.01
ds = 0.01;

i  = find(Hh > ds, 1, 'last') + 1;
ws_h = ww(i);

figure(5); clf
hl = plot(wn, Hh, 'LineWidth', 1.5); grid on; hold on
yline(ds, 'r--', '\delta_s');
axis([0.48 0.52 0 0.02]) % zoom on the stopband edge
xlabel('\omega / \pi'); ylabel('|H|')
title('2.1(d) Hamming: stopband edge (\delta_s = 0.01)')
try, datatip(hl, wn(i), Hh(i)); end

fprintf('2.1(d) Hamming      ws = %.4f rad = %.4f*pi\n', ws_h, ws_h/pi);

%% 2.1(e) Is the cutoff halfway between wp and ws?
mid_r = (wp_r + ws_r)/2;
mid_h = (wp_h + ws_h)/2;

fprintf('\n2.1(e) Midpoint, Rectangular = %.4f*pi\n', mid_r/pi);
fprintf('       Midpoint, Hamming     = %.4f*pi\n', mid_h/pi);
fprintf('       Cutoff wc             = %.4f*pi\n', wc);
% Yes, the transition band is centered on the cutoff frequency wc. 
% Both midpoints come out at about 0.400*pi.