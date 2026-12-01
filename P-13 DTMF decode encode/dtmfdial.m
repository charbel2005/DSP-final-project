function xx = dtmfdial(keyNames, fs)
%DTMFDIAL  Create a signal vector of tones which will dial
%          a DTMF (Touch Tone) telephone system.
%
%  usage:  xx = dtmfdial(keyNames,fs)
%   keyNames = vector of characters containing valid key names
%         fs = sampling frequency
%         xx = signal vector that is the concatenation of DTMF tones.

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.4 - Telephone Numbers (dialer from Warm-up 3.1)
%  Group 7

% TODO: Define dtmf.keys (4x4 key layout), dtmf.colTones, dtmf.rowTones
% TODO: For each key name:
%         - find its row/column in dtmf.keys
%         - reject illegitimate key names (error checking)
%         - generate 0.20 s tone pair (sum of equal-amplitude sinusoids)
%         - append ~0.05 s of silence between tone pairs
