%% Final Project: Transition Zone of the LPF - Section 2.2

ww = 0:pi/20000:pi; % omega-hat from 0 to pi
pb = @(H,d) ww(find(abs(H-1) > d, 1) - 1); % passband edge
sb = @(H,d) ww(find(H > d, 1, 'last') + 1); % stopband edge

rect   = fir1(30, 0.4, rectwin(31), 'noscale');  % 2.1 rectangular, M = 30
ham   = fir1(30, 0.4, hamming(31), 'noscale');  % 2.1 Hamming, M = 30

Hr   = abs(freqz(rect, 1, ww));
Hh   = abs(freqz(ham, 1, ww));

%% 2.2(a) Transition widths
dw_r = sb(Hr, 0.1)  - pb(Hr, 0.1) % rectangular
dw_h = sb(Hh, 0.01) - pb(Hh, 0.01) % Hamming

%% 2.2(b) Ripple sizes
ripple_r = max(Hr) - 1 % narrow transition, big ripple
ripple_h = max(Hh) - 1 % wide transition, small ripple

%% 2.2(c) Hamming, M = 60
ham60 = fir1(60, 0.4, hamming(61), 'noscale');  % 2.2(c) Hamming, M = 60
Hh60 = abs(freqz(ham60, 1, ww));

wp60  = pb(Hh60, 0.01) % ~1.101 rad
ws60  = sb(Hh60, 0.01) % ~1.413 rad
dw_60 = ws60 - wp60  % ~0.312 rad

%% 2.2(d)