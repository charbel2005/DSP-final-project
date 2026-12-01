function hh = dtmfdesign(fb, L, fs)
%DTMFDESIGN
%   hh = dtmfdesign(fb, L, fs)
%       returns a matrix (L by length(fb)) where each column contains
%       the impulse response of a BPF, one for each frequency in fb
%     fb = vector of center frequencies
%      L = length of FIR bandpass filters
%     fs = sampling freq
%
%   Each BPF must be scaled so that its frequency response has a
%   maximum magnitude equal to one.

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.1 - Simple Bandpass Filter Design
%  Group 7

% Initialize L x 8 matrix for DTMF filters
hh = zeros(L, length(fb));
% 8 betas (one for each cenering freq)
beta = zeros(1, length(fb));
% flip n to be a column vector
n = (0:L-1)';

for nn = 1:length(fb)
   
    h_nobeta = cos((2*pi*fb(nn).*n) / fs);
    H_nobeta = freekz(h_nobeta, 1, 1024);
    
    % Numerical approach for scaling
    peak = max(abs(H_nobeta));
    beta(nn) = 1 / peak;
    
    h = beta(nn) .* h_nobeta;
    hh(:, nn) = h;
end

