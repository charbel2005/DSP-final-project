%% Lab 2.1a and 2.1b - Designing rectangular windowed filter - Measuring 
... stop band and pass band edges 
clear; clc; close all;

%% Filter specs
M   = 30;            % filter order
w_c = 0.4*pi;        % cutoff freq  (check: handout said 0.5*pi?)
n   = 0:M;           % "n index" vector
nsh = n - M/2;       % shifted index, centers the sinc

%% Filter coefficients
h_d_n = sin(w_c*nsh)./(pi*nsh);   % ideal coefficients
h_d_n(nsh==0) = w_c/pi;           % fix the divide by zero

% rectangular window: h_d_n alone is the filter

%% Frequency response
w = linspace(0, pi, 10000);       % test frequency vector
H = freekz(h_d_n, 1, w);          % complex response 
H_mag = abs(H);                   % magnitude |H|

%% Pass / block check for pass band
d = 0.1;                          % tolerance

T = checkNearZeroOrOne(w, H_mag, 0.1);
idx_p = find(T.("Near_1 (pass)") == "no", 1);   % first row that fails for 
                                                    ... the passband 
wp_over_pi_pass = T.w_over_pi(idx_p - 1);         % last row that passes for 
                                                    ... the passband

fprintf('Measured passband edge: wp = %.4f*pi rad/sample\n', wp_over_pi_pass);

%% Pass / block check for stop band
% same tolerance d and table T

idx_s = find(T.("Near_0 (block)") == "no", 1, 'last');  % last row that is not blocked
ws_over_pi = T.w_over_pi(idx_s + 1);                    % next row: stopband starts
fprintf('Measured stopband edge: ws = %.4f*pi rad/sample\n', ws_over_pi);

%% Plots
% The plot shows the magnitude response for the rectangular-window lowpass 
% filter (M = 30, wc = 0.4π). The passband edge was measured as ωp ≈ 0.3702π 
% and the stopband edge as ωs ≈ 0.4297π, giving a transition width of 
% Δω ≈ 0.0595π. 

figure;
plot(w/pi, H_mag); hold on; grid on;
yline(1.1, '--r'); yline(0.9, '--r');       % 1 ± 0.1 band
yline(0.1, '--m');                          % stopband limit
xlabel('\omega / \pi'); ylabel('|H(e^{j\omega})|');
title('Rectangular window: passband edge (\delta_p = 0.1)');

%% Question (e): is the cutoff frequency halfway between wp and ws?
midway = (wp_over_pi_pass + ws_over_pi)/2;

if abs(midway - w_c/pi) < 1e-3          % within a tolerance 
    fprintf('The cutoff is midway between the passband and stopband edges.\n');
else
    fprintf('The cutoff is not midway between the passband and stopband edges.\n');
end

%% Function to measure pass band and stop band edges 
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


