function bits = demodulate(r, scheme)
% DEMODULATE  (equalised) complex symbols -> bits, hard decision.
% Exact inverse of MODULATE.
switch scheme
    case 'BPSK'
        bits = double(real(r) > 0);

    case 'QPSK'
        b = zeros(2, length(r));
        b(1,:) = real(r) > 0;
        b(2,:) = imag(r) > 0;
        bits = b(:).';

    case 'QPSK_NonGray'
        b0 = real(r) > 0;
        b1 = xor(imag(r) > 0, b0);                   % Q decision inverted on the right half
        b = zeros(2, length(r));
        b(1,:) = b0;  b(2,:) = b1;
        bits = b(:).';

    case '8PSK'
        pos = [0 1 3 2 7 6 4 5];                     % same table as MODULATE
        inv = zeros(1, 8);  inv(pos + 1) = 0:7;      % angle position -> label
        p   = mod(round(angle(r) / (pi/4)), 8);      % nearest of the 8 angles (wraps at 2*pi)
        idx = inv(p + 1);
        b = zeros(3, length(r));
        b(1,:) = floor(idx/4);
        b(2,:) = floor(mod(idx, 4)/2);
        b(3,:) = mod(idx, 2);
        bits = b(:).';

    case '16QAM'
        r = r * sqrt(2.5);                           % undo the scaling
        [i0, i1] = levelBits(real(r));
        [q0, q1] = levelBits(imag(r));
        b = zeros(4, length(r));
        b(1,:) = i0; b(2,:) = i1; b(3,:) = q0; b(4,:) = q1;
        bits = b(:).';

    case 'BFSK'
        bits = double(imag(r) > real(r));            % compare phi2 vs phi1 correlator

    otherwise
        error('Unknown scheme: %s', scheme);
end
end

function [b0, b1] = levelBits(x)
% snap to nearest level in {-3,-1,1,3}, then Gray bits: -3=00 -1=01 1=11 3=10
lv = 2*round((x - 1)/2) + 1;
lv = max(min(lv, 3), -3);
b0 = lv > 0;            % sign bit
b1 = abs(lv) < 2;       % 1 for the inner levels (-1, +1)
end
