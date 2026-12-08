function k = bitsPerSymbol(scheme)
% BITSPERSYMBOL  Number of bits carried by one symbol of the given scheme.
switch scheme
    case {'BPSK', 'BFSK'},           k = 1;
    case {'QPSK', 'QPSK_NonGray'},   k = 2;
    case '8PSK',                     k = 3;
    case '16QAM',                    k = 4;
    otherwise, error('Unknown scheme: %s', scheme);
end
end
