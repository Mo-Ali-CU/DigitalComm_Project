function bits = ofdmDemap(Z, scheme)
% OFDMDEMAP  N x F equalised subcarrier symbols (Es = 1) -> L x F hard-decision bits.
k    = bitsPerSymbol(scheme);
bits = reshape(demodulate(Z(:).' * sqrt(k), scheme), [], size(Z, 2));
end
