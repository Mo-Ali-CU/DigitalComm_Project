function ber = berTheory(scheme, snrDB, channel)
% BERTHEORY  Theoretical BER, channel = 'awgn' or 'rayleigh'.
% Rayleigh BER = AWGN BER averaged over the exponential pdf of |h|^2.
ber = zeros(size(snrDB));
for i = 1:length(snrDB)
    g = 10^(snrDB(i)/10);                        % Eb/N0 (linear)
    if strcmp(channel, 'awgn')
        ber(i) = awgnBer(scheme, g);
    else
        f = @(x) awgnBer(scheme, x) .* exp(-x/g) / g;
        ber(i) = integral(f, 0, Inf);
    end
end
end

function p = awgnBer(scheme, g)
switch scheme
    case {'BPSK', 'QPSK'}
        p = 0.5 * erfc(sqrt(g));
    case '8PSK'           % Gray: Pb ~ Ps/3
        p = (1/3) * erfc(sqrt(3*g) * sin(pi/8));
    case '16QAM'          % Gray-coded approximation
        a = sqrt(0.4*g);
        p = 3/8*erfc(a) + 1/4*erfc(3*a) - 1/8*erfc(5*a);
    case 'BFSK'           % orthogonal, coherent
        p = 0.5 * erfc(sqrt(g/2));
    otherwise
        error('No theory formula for %s', scheme);
end
end
