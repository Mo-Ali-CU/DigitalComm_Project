function msg = channelDecode(rcw, code)
% CHANNELDECODE  hard-decision decoding of every row of rcw (blocks x n) -> (blocks x k).
%   Same toolbox / toolbox-free choice as CHANNELENCODE.
switch code.type
    case 'hamming'
        msg = decode(rcw, code.n, code.k, 'hamming/binary');
    case 'bch'
        if exist('bchdec', 'file')
            msg = double(bchdec(gf(rcw), code.n, code.k).x);
        else
            msg = bchDecodeOwn(rcw, code.n, code.k);
        end
    otherwise
        error('Unknown code type: %s', code.type);
end
end
