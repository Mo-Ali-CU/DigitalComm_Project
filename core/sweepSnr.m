function [ber, ser] = sweepSnr(scheme, fading, cfg)
% SWEEPSNR  g. repeat SIMULATELINK for every SNR value in cfg.snrDB
rng(cfg.seed);
ber = zeros(size(cfg.snrDB));  ser = ber;
for i = 1:length(cfg.snrDB)
    [ber(i), ser(i)] = simulateLink(scheme, cfg.snrDB(i), fading, cfg);
end
end
