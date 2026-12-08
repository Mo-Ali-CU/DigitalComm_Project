function [tx, x] = ofdmModulate(X, cp)
% OFDMMODULATE  N-point IFFT (unitary scaling, E|x|^2 = 1) + cyclic prefix of cp samples.
%   x  : N x F time-domain OFDM symbols,   tx : (cp+N) x F with the prefix added
N  = size(X, 1);
x  = sqrt(N) * ifft(X, N, 1);
tx = [x(end-cp+1:end, :); x];
end
