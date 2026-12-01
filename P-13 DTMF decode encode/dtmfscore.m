function sc = dtmfscore(xx, hh)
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

% TODO: Scale the input x[n] to the range [-2,+2] (line given in lab Fig. 6)
% TODO: Filter xx with hh (firfilt or conv)
% TODO: Score = 1 if max|y[n]| >= 0.59, otherwise 0
% TODO: (Optional, debugging) plot first 200-500 points of y[n] - Part 4.2(e)
