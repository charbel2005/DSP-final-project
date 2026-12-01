function keys = dtmfrun(xx, L, fs)
%DTMFRUN    keys = dtmfrun(xx,L,fs)
%    returns the list of key names found in xx.
%    keys = array of characters, i.e., the decoded key names
%      xx = DTMF waveform
%       L = filter length
%      fs = sampling freq

%  P-13: Encoding and Decoding Touch-Tone (DTMF) Signals
%  Section 4.3 - DTMF Decode Function
%  Group 7
%
%  Calls: dtmfdesign.m, dtmfscore.m,
%         dtmfcut.m (provided in DTMFdecodeLab.zip)

% 8 centering frequencies for the passband filters
fb = [697, 770, 852, 941, 1209, 1336, 1477, 1633]; % Hz
% Init keys
key_table = ['1','2','3','A';
    '4','5','6','B';
    '7','8','9','C';
    '*','0','#','D'];

% Design the filter bank: hh = L x 8 matrix, one BPF per column
hh = dtmfdesign(fb, L, fs);

% Find start/stop of each tone burst
[nstart, nstop] = dtmfcut(xx, fs);

score = zeros(1, length(fb));
keys = zeros(1, length(nstart));
for nn = 1:length(nstart)
    % Extract one DTMF tone
    x_seg = xx(nstart(nn):nstop(nn));

    % Score the tone with all eight BPFs
    for n = 1:length(fb)
        score(n) = dtmfscore(x_seg, hh(:, n), false);
    end

    % Need exactly one row tone (filters 1-4) and one column tone (5-8)
    row = find(score(1:4));
    col = find(score(5:8));
    if length(row) == 1 && length(col) == 1
        keys(nn) = key_table(row, col);
    else
        keys(nn) = -1;      % error indicator: too many / too few tones
    end
end

% keys holds character codes; return text (like lab Fig. 8) when every
% tone decoded, otherwise keep the numbers so the -1s are visible
if all(keys ~= -1)
    keys = char(keys);
end
