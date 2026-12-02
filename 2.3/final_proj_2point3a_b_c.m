%% Final project 2.3a - designing FIR Filter to Meet Given Specs
% specifications 
wp = 0.68; ws = 0.72; wc = 0.70; dp = 0.01; ds = 0.01;   % frequencies in units of pi

%% truncated ideal sinc, no window to show limits 
M = 20;  n = 0:M;
h = 0.7*sinc(0.7*(n - M/2));     
[H, w] = freekz(h, 1, 2048);

%% Plotting sketch of an ideal filter and template
figure; hold on
plot([0 wc wc 1], [1 1 0 0], 'r', 'LineWidth', 3)   % ideal LPF
plot([0 ws ws 1], [1+dp 1+dp ds ds], 'r--')     % upper limits
plot([0 wp wp], [1-dp 1-dp 0], 'r--')   % lower limits
plot(w/pi, abs(H), 'b', 'LineWidth', 1.5)   % truncated ideal sinc
xline(wp, ':', '\omega_p'); xline(ws, ':', '\omega_s');
xlabel('\omega / \pi'); ylabel('|H|'); axis([0 1 -0.05 1.15]); grid on
title('Ideal LPF and spec template')
legend('Ideal LPF', 'Template', '', 'Illustrative response')  



