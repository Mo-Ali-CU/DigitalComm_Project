function h = rayleighChannel(rows, cols)
% RAYLEIGHCHANNEL  h = hr + j*hi, hr and hi ~ N(0, 1/2)  ->  |h| Rayleigh, E|h|^2 = 1
%   rayleighChannel(n)         -> 1 x n row vector
%   rayleighChannel(rows,cols) -> rows x cols matrix
if nargin < 2, cols = rows; rows = 1; end
h = sqrt(0.5) * (randn(rows, cols) + 1j*randn(rows, cols));
end
