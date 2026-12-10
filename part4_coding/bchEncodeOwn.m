function cw = bchEncodeOwn(msg, n, k)
% BCHENCODEOWN  systematic BCH encoder (rows of msg are messages) -> [msg, parity]
B  = bchSetup(n, k);
cw = [msg, mod(msg * B.Gp, 2)];
end
