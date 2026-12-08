function plotBfskPsd(cfg)
% BFSK section 1.5 - simulated PSD of the baseband equivalent signal.
%   Signal set: s_i(t) = sqrt(2Eb/Tb) cos(2*pi*f_i*t),  f_i = (nc+i)/Tb, i = 1,2
%   Basis functions: phi_i(t) = sqrt(2/Tb) cos(2*pi*f_i*t)  (orthonormal, 2-D signal space)
%   Baseband equivalent (carrier removed):
%       bit 0 : s1(t) = sqrt(2Eb/Tb)                      (constant)
%       bit 1 : s2(t) = sqrt(2Eb/Tb) exp(j*2*pi*t/Tb)     (tone at 1/Tb)
% (BFSK BER vs theory is produced with the other schemes: ber_BFSK_awgn.png)
rng(cfg.seed);
p  = cfg.psd;  Eb = cfg.Eb;  Tb = p.Tb;
Fs = p.samplesPerBit / Tb;                     % sampling frequency
Ns = round(Tb * Fs);                           % samples per bit
t  = (0:Ns-1) / Fs;                            % time vector of one bit

s1 = sqrt(2*Eb/Tb) * ones(1, Ns);              % bit 0
s2 = sqrt(2*Eb/Tb) * exp(1j*2*pi*t/Tb);        % bit 1

% Ensemble average of periodograms |FFT(x)|^2 / (Length*Fs)
psdSum = zeros(1, p.nFft);
for k = 1:p.numFrames
    bits = randi([0 1], 1, p.bitsPerFrame);
    W    = s1(:)*(bits == 0) + s2(:)*(bits == 1);      % Ns x bitsPerFrame, one column per bit
    x    = W(:).';                                     % baseband waveform of the frame
    X    = fftshift(fft(x, p.nFft));
    psdSum = psdSum + abs(X).^2 / (length(x) * Fs);
end
psd  = psdSum / p.numFrames;
freq = (-p.nFft/2 : p.nFft/2 - 1) * (Fs / p.nFft);     % (f - fc)*Tb

figure('Visible', 'off');
plot(freq, 10*log10(psd), 'b-', 'LineWidth', 1.5);
grid on; xlim([-4 5]); ylim([-40 10]);
xlabel('Normalized Frequency (f - f_c)T_b');
ylabel('Power Spectral Density (dB/Hz)');
title('Simulated Baseband PSD of BFSK Signal');
saveFig('bfsk_psd', cfg); close;
end
