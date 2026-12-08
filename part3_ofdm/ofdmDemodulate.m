function Y = ofdmDemodulate(rx, cp)
% OFDMDEMODULATE  remove the cyclic prefix, N-point FFT (unitary scaling).
N = size(rx, 1) - cp;
Y = fft(rx(cp+1:end, :), N, 1) / sqrt(N);
end
