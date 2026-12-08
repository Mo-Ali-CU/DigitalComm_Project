function padded = repetitionEncode(b, R, L)
% REPETITIONENCODE  rate-1/R repetition code + zero padding up to L bits per OFDM symbol.
%   b : K x F information bits (K = floor(L/R)),  R = 1 means "no coding".
%   e.g. QPSK, R = 5: 51 data bits -> 255 coded bits + 1 zero = 256 bits for the mapper.
coded  = repelem(b, R, 1);
padded = [coded; zeros(L - size(coded, 1), size(b, 2))];
end
