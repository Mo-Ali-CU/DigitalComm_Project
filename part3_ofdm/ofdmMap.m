function X = ofdmMap(bits, scheme)
% OFDMMAP  L x F bits -> N x F subcarrier symbols, scaled to Es = 1 (SNR = Es/N0).
% Uses the same MODULATE as the single-carrier parts (which is scaled to Eb = 1).
k = bitsPerSymbol(scheme);
X = reshape(modulate(bits(:).', scheme) / sqrt(k), [], size(bits, 2));
end
