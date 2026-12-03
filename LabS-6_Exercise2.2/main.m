%% Lab S-6: Transition Zone of the LPF - Section 2.2
ww = 0:pi/20000:pi;                                 % omega-hat from 0 to pi
pb = @(H,d) ww(find(abs(H-1) > d, 1) - 1);          % passband edge
sb = @(H,d) ww(find(H > d, 1, 'last') + 1);         % stopband edge

rect = fir1(30, 0.4, rectwin(31), 'noscale');       % 2.1 rectangular, M = 30
ham  = fir1(30, 0.4, hamming(31), 'noscale');       % 2.1 Hamming, M = 30
Hr   = abs(freqz(rect, 1, ww));
Hh   = abs(freqz(ham,  1, ww));

%% 2.2(a) Transition widths
dw_r = sb(Hr, 0.1)  - pb(Hr, 0.1);                  % rectangular
dw_h = sb(Hh, 0.01) - pb(Hh, 0.01);                  % Hamming, ~0.624 rad

%% 2.2(b) Ripple sizes
ripple_r = max(Hr) - 1;                             % narrow transition, big ripple
ripple_h = max(Hh) - 1;                             % wide transition, small ripple
% Comment: "when comparing two M th order filters, the one with a smaller
% transition width will have larger ripples." -> True

fprintf('2.2(a) Transition width: rectangular = %.4f rad, Hamming = %.4f rad\n', dw_r, dw_h);
fprintf('2.2(b) Passband ripple:   rectangular = %.4f,     Hamming = %.4f\n', ripple_r, ripple_h);

%% 2.2(c) Hamming, M = 60
ham60 = fir1(60, 0.4, hamming(61), 'noscale');      % 2.2(c) Hamming, M = 60
Hh60  = abs(freqz(ham60, 1, ww));
wp60  = pb(Hh60, 0.01);                              % ~1.101 rad
ws60  = sb(Hh60, 0.01);                              % ~1.413 rad
dw_60 = ws60 - wp60;                                % ~0.312 rad
fprintf('2.2(c) Hamming M = 60: wp = %.4f rad, ws = %.4f rad, width = %.4f rad\n', wp60, ws60, dw_60);

%% 2.2(d) Transition width vs. filter length
L30 = 31;  L60 = 61;                                % L = M + 1
ratio = dw_h / dw_60;                                % ~2.0 -> doubling order halves width
C30   = dw_h  * L30;                                 % ~19.3
C60   = dw_60 * L60;                                 % ~19.0
C     = mean([C30 C60]);                             % ~19.2 rad
C_over_pi = C / pi;                                  % ~6.1 -> C ≈ 6.1*pi
fprintf('2.2(d) Width ratio M=30/M=60 = %.3f, C = %.2f rad = %.2f*pi\n', ratio, C, C_over_pi);

% plotting both Hamming responses
figure;
plot(ww, Hh, ww, Hh60, 'LineWidth', 1.2); grid on;
xlabel('\omega-hat (rad)'); ylabel('|H(e^{j\omega})|');
legend('Hamming, M = 30', 'Hamming, M = 60');
title('Transition width halves when the order doubles');

% When the order doubles from M = 30 to M = 60 the transition width is cut in half, from about
% 0.624 rad to 0.312 rad. Since dw gets smaller by the same factor that L
% gets larger, dw is inversely proportional to L as shown in dw = C/L.
% 31*0.624 = 19.3 and 61*0.312 = 19.0. So C is about 19, which is
% about 6.1*pi, for a Hamming window with delta = 0.01.
