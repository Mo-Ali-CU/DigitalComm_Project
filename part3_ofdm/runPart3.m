function runPart3()
% RUNPART3  OFDM system over Rayleigh channels (project part 3).
%   BPSK and 16QAM, flat and frequency-selective Rayleigh channel, with and without
%   rate-1/5 repetition code  ->  4 BER curves per modulation.
%   (long run: stops at cfg.targetErrors errors per point, up to cfg.maxFrames symbols)
cfg = config('part3');
fprintf('PART 3: OFDM over Rayleigh fading\n');
rng(cfg.seed);

nS = numel(cfg.schemes);  nC = numel(cfg.labels);  nSnr = numel(cfg.snrDB);
BER = zeros(nS, nC, nSnr);  errors = BER;  bitsTested = BER;

for m = 1:nS
    scheme = cfg.schemes{m};
    for c = 1:nC
        for s = 1:nSnr
            [ne, nb] = simulateOfdmPoint(scheme, cfg.channels{c}, cfg.repetition(c), ...
                                         cfg.snrDB(s), cfg);
            BER(m,c,s) = ne/nb;  errors(m,c,s) = ne;  bitsTested(m,c,s) = nb;
            fprintf('%-6s | %-26s | %2d dB | BER %.4g (%d/%d)\n', ...
                displayName(scheme), cfg.labels{c}, cfg.snrDB(s), ne/nb, ne, nb);
        end
    end
end
finishPart3(BER, errors, bitsTested, cfg);
end
