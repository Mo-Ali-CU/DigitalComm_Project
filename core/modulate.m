function symbols = modulate(bits, scheme)
% MODULATE  bits (row vector of 0/1) -> complex baseband symbols.
% Every constellation is scaled so that Eb = 1  ->  N0 = Eb / (Eb/N0) = 1 / SNR.
%
%   BPSK         : 0 -> -1, 1 -> +1                              (Es = 1)
%   QPSK         : b0 on I, b1 on Q, 0 -> -1, 1 -> +1 (Gray, Fig. 2)  (Es = 2)
%   QPSK_NonGray : 00->(-1-j) 01->(-1+j) 10->(+1+j) 11->(+1-j) (Fig. 3)
%   8PSK         : Gray-coded circle of Fig. 2, radius sqrt(3)   (Es = 3)
%   16QAM        : b0b1 on I, b2b3 on Q, Gray: 00->-3 01->-1 11->+1 10->+3
%                  scaled by 1/sqrt(2.5)                         (Es = 4)
%   BFSK         : bit 0 -> phi1 (real axis), bit 1 -> phi2 (imag axis)
switch scheme
    case 'BPSK'
        symbols = 2*bits - 1;

    case 'QPSK'
        b = reshape(bits, 2, []);
        symbols = (2*b(1,:) - 1) + 1j*(2*b(2,:) - 1);

    case 'QPSK_NonGray'
        b = reshape(bits, 2, []);
        I = 2*b(1,:) - 1;
        Q = (2*b(2,:) - 1) .* (1 - 2*b(1,:));      % Q is flipped when b0 = 1
        symbols = I + 1j*Q;

    case '8PSK'
        b   = reshape(bits, 3, []);
        idx = 4*b(1,:) + 2*b(2,:) + b(3,:);          % decimal value 0..7
        pos = [0 1 3 2 7 6 4 5];                     % angle position (x pi/4) of each label
        symbols = sqrt(3) * exp(1j*pi/4*pos(idx + 1));

    case '16QAM'
        b   = reshape(bits, 4, []);
        lut = [-3 -1 3 1];                           % index = 2*b0 + b1 + 1
        symbols = (lut(2*b(1,:) + b(2,:) + 1) + 1j*lut(2*b(3,:) + b(4,:) + 1)) / sqrt(2.5);

    case 'BFSK'
        symbols = (bits == 0) + 1j*(bits == 1);

    otherwise
        error('Unknown scheme: %s', scheme);
end
end
