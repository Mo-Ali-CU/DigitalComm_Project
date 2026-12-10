function cw = channelEncode(msg, code)
% CHANNELENCODE  encode every row of msg (blocks x k) -> codewords (blocks x n).
%   Hamming : MATLAB encode().
%   BCH     : MATLAB bchenc() when the Communications Toolbox is installed,
%             otherwise the toolbox-free encoder bchEncodeOwn() (same code).
switch code.type
    case 'hamming'
        cw = encode(msg, code.n, code.k, 'hamming/binary');
    case 'bch'
        if exist('bchenc', 'file')
            cw = double(bchenc(gf(msg), code.n, code.k).x);
        else
            cw = bchEncodeOwn(msg, code.n, code.k);
        end
    otherwise
        error('Unknown code type: %s', code.type);
end
end
