function ber = simulateCodedLink(code, ebNoDB, cfg)
% SIMULATECODEDLINK  BER of  info bits -> channel code -> modulate -> AWGN -> demodulate -> decode.
%   Eb/N0 is the energy per INFORMATION bit:  Ec = R*Eb  (R = k/n).
%   MODULATE gives Ec = 1 (energy per coded bit), so  N0 = Ec / (R * Eb/N0).
%   Stops after cfg.maxErrors bit errors or code.maxBlocks blocks.
%   Returns the measured BER; 0 means no error was seen (the plots hide such points).
k    = bitsPerSymbol(code.scheme);
R    = code.k / code.n;
N0   = cfg.Eb / (R * 10^(ebNoDB/10));
nErr = 0;  nBit = 0;  nBlk = 0;
while nErr < cfg.maxErrors && nBlk < code.maxBlocks
    msg  = randi([0 1], cfg.batch, code.k);          % information bits
    cw   = channelEncode(msg, code);                 % channel encoder
    bits = reshape(cw.', 1, []);                     % one row of coded bits
    pad  = mod(-numel(bits), k);                     % whole number of symbols
    x    = modulate([bits, zeros(1, pad)], code.scheme);
    y    = transmit(x, N0, false);                   % AWGN channel
    rb   = demodulate(y, code.scheme);
    rb   = rb(1:numel(bits));                        % drop padding
    dec  = channelDecode(reshape(rb, code.n, []).', code);
    nErr = nErr + sum(dec(:) ~= msg(:));
    nBit = nBit + numel(msg);
    nBlk = nBlk + cfg.batch;
end
ber = nErr / nBit;                                   % no made-up floor: 0 -> not drawn (maskZeros in the plots)
end
