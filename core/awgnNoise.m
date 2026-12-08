function n = awgnNoise(sz, N0)
% AWGNNOISE  n = nc + j*ns, nc and ns ~ N(0, N0/2).
%   sz : length (-> 1 x sz row vector) or a size vector such as size(matrix)
if isscalar(sz), sz = [1 sz]; end
n = sqrt(N0/2) * (randn(sz) + 1j*randn(sz));
end
