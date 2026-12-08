function p = interleaveIndex(L, rows)
% INTERLEAVEINDEX  block interleaver permutation: write by columns, read by rows.
%   Size is rows x (L/rows): 32x8 for BPSK (L=256), 32x16 for QPSK, 32x32 for 16QAM.
%   Interleave:    out = in(p, :)         De-interleave:  out(p, :) = in
p = reshape(reshape(1:L, rows, []).', [], 1);
end
