%% Final Project 2.3 - Design FIR Filter to Meet Given Specs
wp = 0.68; ws = 0.72; dp = 0.01; ds = 0.01;   % specs (units of pi)
wc = (wp + ws)/2;                             % cutoff = 0.70

%% 2.3(a) Ideal LPF and spec template
figure; hold on
plot([0 wc wc 1], [1 1 0 0], 'r', 'LineWidth', 2)            % ideal LPF
plot([0 wp wp], [1-dp 1-dp 0], 'r--')                        % passband lower limit
plot([0 ws ws 1], [1+dp 1+dp ds ds], 'r--')                  % upper limits
xline(wp, ':', '\omega_p'); xline(ws, ':', '\omega_s');
xlabel('\omega / \pi'); ylabel('|H|'); axis([0 1 -0.05 1.15]); grid on
title('Ideal LPF and spec template')
legend('Ideal LPF', 'Template')

%% 2.3(b) Predicting filter length using dw = C/L from 2.2(d)
C  = 19.2;                  % from 2.2(d)
dw = (ws - wp)*pi;          % transition width = 0.04*pi rad
L  = ceil(C/dw);            % L = 153
M  = L - 1;                 % M = 152
fprintf('2.3(b) Predicted length L = %d (M = %d)\n', L, M);

%% 2.3(c) Designing the Hamming LPF and checking the specs
h = fir1(M, wc, hamming(L), 'noscale');
ww = 0:pi/20000:pi;
H = abs(freqz(h, 1, ww));

pass_err = max(abs(H(ww <= wp*pi) - 1));   % ~0.0083
stop_err = max(H(ww >= ws*pi));          % ~0.0084
meets_spec = pass_err <= dp && stop_err <= ds;   % 1 = meets specs
fprintf('2.3(c) Passband error = %.4f, stopband error = %.4f (spec 0.01)\n', pass_err, stop_err);
if meets_spec, fprintf('       The M = %d filter meets the specs\n', M);
else, fprintf('       The M = %d filter does NOT meet the specs\n', M); end

figure; hold on
plot(ww/pi, H, 'b')
plot([0 wp wp], [1-dp 1-dp 0], 'r--')
plot([0 ws ws 1], [1+dp 1+dp ds ds], 'r--')
xlabel('\omega / \pi'); ylabel('|H|'); axis([0 1 -0.05 1.15]); grid on
title('Hamming LPF, M = 152')
legend('Hamming LPF', 'Template')