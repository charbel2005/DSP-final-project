function sc = dtmfscore(xx, hh, doPlot)
%DTMFSCORE
%   usage:  sc = dtmfscore(xx, hh)
%   returns a score based on the max amplitude of the filtered output
%      xx = input DTMF tone
%      hh = impulse response of ONE bandpass filter
%
%   The signal detection is done by filtering xx with a length-L
%   BPF, hh, and then finding the maximum amplitude of the output.
%   The score is either 1 or 0.
%      sc = 1 if max(|y[n]|) is greater than, or equal to, 0.59
%      sc = 0 if max(|y[n]|) is less than 0.59

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.2 - A Scoring Function
%  Group 7

% DONE: Scale the input x[n] to the range [-2,+2] (line given in lab Fig. 6)
% DONE: Filter xx with hh (firfilt or conv)
% DONE: Score = 1 if max|y[n]| >= 0.59, otherwise 0
% DONE: (Optional, debugging) plot first 200-500 points of y[n] - Part 4.2(e)

% Scale the input x[n] to the range [-2,+2]
xx = xx*(2/max(abs(xx)));

% Filter the tone segment with the BPF
yy = conv(xx, hh);

% Score = 1 if max|y[n]| >= 0.59, otherwise 0
sc = double( max(abs(yy)) >= 0.59 );

% Debugging plot of the first 500 samples of y[n]
if nargin > 2 && doPlot
    Nplot = min(500, length(yy));
    n = 0:Nplot-1;
    plot(n, yy(1:Nplot), 'b'); hold on;
    plot([0 Nplot-1], [ 0.59  0.59], 'r--');   % detection threshold
    plot([0 Nplot-1], [-0.59 -0.59], 'r--');
    hold off; grid on;
    ylim([-1.5 1.5]);
    xlabel('n (samples)'); ylabel('y[n]');
    title(sprintf('BPF output, max|y[n]| = %.2f, score = %d', max(abs(yy)), sc));
end