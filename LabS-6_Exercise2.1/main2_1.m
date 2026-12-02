%% 2.1a, 2.1b, 2.1c, 2.1d, 2.1e, - Designing rectangular and Hamming 
% windowed filter - Measuring stop band and pass band edges 
clear; clc; close all;

%% 2.1 Setup: filter specs
M   = 30;            % filter order
w_c = 0.4*pi;        % cutoff freq
n   = 0:M;           % "n index" vector
nsh = n - M/2;       % shifted index, centers the sinc

%% 2.1 Setup: ideal (rectangular window) filter coefficients
h_d_n = sin(w_c*nsh)./(pi*nsh);   % ideal coefficients
h_d_n(nsh==0) = w_c/pi;           % fix the divide by zero

% rectangular window: h_d_n alone is the filter

%% 2.1 Setup: frequency response of the rectangular window filter
w = linspace(0, pi, 10000);       % test frequency vector
H = freqz(h_d_n, 1, w);          % complex response 
H_mag = abs(H);                   % magnitude |H|

%% 2.1(a) Rectangular window: passband edge (delta_p = 0.1)
d = 0.1;                          % tolerance

T = checkNearZeroOrOne(w, H_mag, d);
idx_p = find(T.("Near_1 (pass)") == "no", 1);   % first row that fails for 
                                                    ... the passband 
wp_over_pi_pass = T.w_over_pi(idx_p - 1);         % last row that passes for 
                                                    ... the passband

fprintf('Measured passband edge: wp = %.4f*pi rad/sample\n', wp_over_pi_pass);

%% 2.1(b) Rectangular window: stopband edge (delta = 0.1)
% same tolerance d and table T

idx_s = find(T.("Near_0 (block)") == "no", 1, 'last');  % last row that is not blocked
ws_over_pi = T.w_over_pi(idx_s + 1);                    % next row: stopband starts
fprintf('Measured stopband edge: ws = %.4f*pi rad/sample\n', ws_over_pi);

%% 2.1(a)-(b) Plot: rectangular window passband and stopband edges
% The plot shows the magnitude response for the rectangular-window lowpass 
% filter (M = 30, wc = 0.4π). The passband edge was measured as ωp ≈ 0.3702π 
% and the stopband edge as ωs ≈ 0.4297π, giving a transition width of 
% Δω ≈ 0.0595π. 

figure;
plot(w/pi, H_mag); hold on; grid on;
yline(1.1, '--r'); yline(0.9, '--r');       % 1 ± 0.1 band
yline(0.1, '--m');                          % stopband limit
xline(wp_over_pi_pass, ':k', '\omega_p'); xline(ws_over_pi, ':k', '\omega_s');  % measured edges
xlabel('\omega / \pi'); ylabel('|H(e^{j\omega})|');
title('Rectangular window: passband and stopband edges (\delta = 0.1)');

%% 2.1(c)-(d) Setup: Hamming window filter
ham = 0.54 - 0.46*cos(2*pi*n/M);  % Hamming window, length M+1
h_ham_n = h_d_n .* ham;           % windowed coefficients

H_ham = freqz(h_ham_n, 1, w);    % complex response
H_mag_h = abs(H_ham);             % magnitude |H|

%% 2.1(c) Hamming window: passband edge (delta_p = 0.01)
d_h = 0.01;                       % tolerance

T_h = checkNearZeroOrOne(w, H_mag_h, d_h);
idx_p_h = find(T_h.("Near_1 (pass)") == "no", 1);   % first row that fails for
                                                        ... the passband
wp_over_pi_ham = T_h.w_over_pi(idx_p_h - 1);          % last row that passes for
                                                        ... the passband

fprintf('Measured Hamming passband edge: wp = %.4f*pi rad/sample\n', wp_over_pi_ham);

%% 2.1(d) Hamming window: stopband edge (delta = 0.01)
% same tolerance d_h and table T_h

idx_s_h = find(T_h.("Near_0 (block)") == "no", 1, 'last');  % last row that is not blocked
ws_over_pi_ham = T_h.w_over_pi(idx_s_h + 1);                % next row: stopband starts
fprintf('Measured Hamming stopband edge: ws = %.4f*pi rad/sample\n', ws_over_pi_ham);

%% 2.1(c)-(d) Plot: Hamming window passband and stopband edges
% The plot shows the magnitude response for the Hamming-window lowpass
% filter (M = 30, wc = 0.4π). The passband edge was measured as ωp ≈ 0.3007π
% and the stopband edge as ωs ≈ 0.4993π, giving a transition width of
% Δω ≈ 0.1986π.

figure;
plot(w/pi, H_mag_h); hold on; grid on;
yline(1.01, '--r'); yline(0.99, '--r');     % 1 ± 0.01 band
yline(0.01, '--m');                         % stopband limit
xline(wp_over_pi_ham, ':k', '\omega_p'); xline(ws_over_pi_ham, ':k', '\omega_s');  % measured edges
xlabel('\omega / \pi'); ylabel('|H(e^{j\omega})|');
title('Hamming window: passband and stopband edges (\delta = 0.01)');

%% 2.1(e) Is the cutoff frequency halfway between wp and ws?
midway = (wp_over_pi_pass + ws_over_pi)/2;

if abs(midway - w_c/pi) < 1e-3          % within a tolerance 
    fprintf('Rectangular: the cutoff is midway between the passband and stopband edges\n');
else
    fprintf('Rectangular: the cutoff is not midway between the passband and stopband edges\n');
end

% same check for the Hamming window
midway_h = (wp_over_pi_ham + ws_over_pi_ham)/2;

if abs(midway_h - w_c/pi) < 1e-3        % within a tolerance
    fprintf('Hamming: the cutoff is midway between the passband and stopband edges\n');
else
    fprintf('Hamming: the cutoff is not midway between the passband and stopband edges\n');
end

%% Local function: measure passband and stopband edges
function T = checkNearZeroOrOne(w, H_mag, param)
w     = w(:);                     % column vectors
H_mag = H_mag(:);

isZero = H_mag < param;           % blocked
isOne  = abs(H_mag - 1) < param;  % passed

labels   = ["no", "yes"];
NearZero = labels(isZero + 1)';
NearOne  = labels(isOne + 1)';

% storing the yes or no for if the var is near zero or one respectively 
T = table(w/pi, H_mag, NearZero, NearOne, ...
    'VariableNames', {'w_over_pi', 'H_mag', 'Near_0 (block)', 'Near_1 (pass)'});
end


