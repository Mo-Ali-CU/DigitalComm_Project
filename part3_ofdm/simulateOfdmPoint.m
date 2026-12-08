function [ne, nb] = simulateOfdmPoint(scheme, channelType, R, snrDB, cfg)
% SIMULATEOFDMPOINT  Monte-Carlo BER of the OFDM link at one SNR (Es/N0) value.
%   chain: bits -> repetition code -> interleaver -> mapper -> IFFT + CP -> channel
%          -> remove CP + FFT -> channel inversion -> demapper -> deinterleaver -> decoder
%   Runs batches of OFDM symbols until cfg.targetErrors errors are seen (between
%   cfg.minFrames and cfg.maxFrames OFDM symbols).   Returns errors ne and bits nb.
k = bitsPerSymbol(scheme);
L = cfg.N * k;                                   % coded bits per OFDM symbol
K = floor(L / R);                                % information bits (51/204 if coded)
p = interleaveIndex(L, cfg.interleaverRows);
N0 = 10^(-snrDB/10);

ne = 0; nb = 0; frames = 0;
while frames < cfg.maxFrames && (frames < cfg.minFrames || ne < cfg.targetErrors)
    F = min(cfg.batch, cfg.maxFrames - frames);
    b = randi([0 1], K, F);                      % information bits
    padded = repetitionEncode(b, R, L);          % coding
    X  = ofdmMap(padded(p, :), scheme);          % interleaver + mapper
    tx = ofdmModulate(X, cfg.cp);                % IFFT + cyclic extension
    [rx, H] = ofdmChannel(tx, channelType, N0, cfg.cp);
    Y  = ofdmDemodulate(rx, cfg.cp);             % receiver: CP removal + FFT
    detected  = ofdmDemap(equalize(Y, H), scheme);   % perfect channel knowledge
    recovered = zeros(L, F);
    recovered(p, :) = detected;                  % inverse interleaver
    bhat = repetitionDecode(recovered, R, K);
    ne = ne + nnz(b ~= bhat);
    nb = nb + numel(b);  frames = frames + F;
end
end
