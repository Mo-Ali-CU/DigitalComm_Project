function [y, h] = transmit(x, N0, fading)
% TRANSMIT  y = h*x + n.   fading = false -> h = 1 (plain AWGN channel)
if fading
    h = rayleighChannel(size(x, 1), size(x, 2));
else
    h = ones(size(x));
end
y = h .* x + awgnNoise(size(x), N0);
end
