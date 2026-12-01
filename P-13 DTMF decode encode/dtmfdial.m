function xx = dtmfdial(key_input, fs, fb, key_matrix)
%DTMFDIAL  Create a signal vector of tones which will dial
%          a DTMF (Touch Tone) telephone system.
%
%  usage:  xx = dtmfdial(keyNames,fs)
%          xx = dtmfdial(keyNames,fs,fb,key_matrix)
%     keyNames = vector of characters containing valid key names
%           fs = sampling frequency
%           fb = (optional) 4 row tones followed by 4 column tones (Hz)
%   key_matrix = (optional) 4x4 char array of key names, laid out like the keypad
%           xx = signal vector that is the concatenation of DTMF tones.

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.4 - Telephone Numbers (dialer from Warm-up 3.1)
%  Group 7

% Default tones and keypad (lab Fig. 1), so the lab's 2-input call works
if nargin < 3
    fb = [697 770 852 941 1209 1336 1477 1633];
end
if nargin < 4
    key_matrix = ['1','2','3','A';
                  '4','5','6','B';
                  '7','8','9','C';
                  '*','0','#','D'];
end

key_input = char(key_input);            % also accept "double-quoted" strings
tt      = (0:round(0.20*fs)-1) / fs;    % exactly 0.20 s of tone
silence = zeros(1, round(0.05*fs));     % 0.05 s gap between tone pairs

xx = [];
for n = 1:length(key_input)
    testKey = key_input(n);
    [r, c] = find(key_matrix == testKey);

    % Reject anything that isn't on the keypad
    if isempty(r)
        error('dtmfdial: invalid key name ''%c''', testKey);
    end

    % Dual tone = row tone + column tone, then a short silence
    tone = cos(2*pi*fb(r)*tt) + cos(2*pi*fb(4+c)*tt);
    xx = [xx, tone, silence];
end
