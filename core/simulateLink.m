function [ber, ser] = simulateLink(scheme, snrDB, fading, cfg)
% SIMULATELINK  One Monte-Carlo run of the single-carrier chain (project steps a-f):
%   bits -> modulate -> channel (+AWGN) -> equalize -> demodulate -> BER / SER
k     = bitsPerSymbol(scheme);
nBits = cfg.nBits - mod(cfg.nBits, k);          % whole number of symbols
bits  = randi([0 1], 1, nBits);                 % a. random bits
x     = modulate(bits, scheme);                 % b. symbols
N0    = cfg.Eb / 10^(snrDB/10);                 %    SNR = Eb/N0
[y,h] = transmit(x, N0, fading);                % c,d. channel + noise
r     = equalize(y, h);                         % e. channel inversion
bitsH = demodulate(r, scheme);                  %    hard decision
errs  = bits ~= bitsH;
ber   = mean(errs);                             % f. BER
ser   = mean(any(reshape(errs, k, []), 1));     %    SER (symbol wrong if any bit wrong)
end
