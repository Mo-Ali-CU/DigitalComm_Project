function runPart4()
% RUNPART4  Channel coding on top of the single-carrier AWGN system (project part 4).
%   1) BPSK  + (7,4)    Hamming       2) BPSK + (15,11) Hamming
%   3) 16-QAM + (255,131) BCH, compared with QPSK + the same BCH code
%   Eb/N0 = energy per INFORMATION bit.  Same mapper, demapper and channel as Part 1.
cfg = config('part4');
fprintf('PART 4: coded single carrier over AWGN\n');
rng(cfg.seed);
nC = numel(cfg.codes);
ber = cell(1, nC);  theory = ber;  uncoded = ber;

for i = 1:nC
    c = cfg.codes(i);
    ber{i}     = zeros(size(c.snrDB));
    for s = 1:numel(c.snrDB)
        ber{i}(s) = simulateCodedLink(c, c.snrDB(s), cfg);
    end
    theory{i}  = codedTheory(c, c.snrDB);
    uncoded{i} = berTheory(c.scheme, c.snrDB, 'awgn');
    fprintf('  %-24s done\n', c.name);
end

%% Figures
plotCodedSingle(cfg.codes(1), ber{1}, theory{1}, uncoded{1}, cfg, 'part4_hamming_7_4');
plotCodedSingle(cfg.codes(2), ber{2}, theory{2}, uncoded{2}, cfg, 'part4_hamming_15_11');
plotHammingCompare(cfg.codes(1:2), ber(1:2), uncoded{1}, cfg);
plotBchCompare(cfg.codes(3:4), ber(3:4), theory(3:4), uncoded(3:4), cfg);

%% Numbers for the answers
fprintf('(a) dmin of (7,4) Hamming = 3\n');
for i = 1:nC
    c = cfg.codes(i);  R = c.k/c.n;  dmin = 2*c.t + 1;
    if strcmp(c.scheme, 'QPSK'), continue; end
    fprintf('Asymptotic coding gain %-22s hard decision R(t+1) = %5.2f dB | soft R*dmin = %5.2f dB\n', ...
        c.name, 10*log10(R*(c.t+1)), 10*log10(R*dmin));
end
for i = 1:2                                      % Hamming: where does coding start to pay off?
    c = cfg.codes(i);  g = 0:0.05:12;
    th = codedTheory(c, g);  un = berTheory(c.scheme, g, 'awgn');
    xo = g(find(th < un, 1));                    % coded curve drops below uncoded
    gain = interp1(log10(un), g, -5) - interp1(log10(th), g, -5);
    fprintf('%-24s crosses uncoded BPSK at %.1f dB | gain at BER 1e-5 = %.2f dB\n', c.name, xo, gain);
end
fprintf('Part 4 results saved in %s\n', cfg.resultsDir);
end
