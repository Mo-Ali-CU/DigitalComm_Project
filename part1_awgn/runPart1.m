function runPart1()
% RUNPART1  Single carrier system over AWGN (project part 1).
%   BPSK, QPSK (Gray Fig.2 and non-Gray Fig.3), 8PSK, 16QAM, BFSK
%   chain: bits -> modulate -> AWGN -> demodulate -> BER, compared with theory.
cfg = config('part1');
fprintf('PART 1: single carrier over AWGN\n');

%% BER vs Eb/N0 of every scheme (steps a-g), AWGN channel
R = runSchemes(cfg, {'awgn'});

%% Plots
plotBerEach(R, cfg, 'awgn');                 % simulation vs theory, one figure per scheme
plotBerAll(R(1:4), cfg, 'awgn');             % task 1: BPSK, QPSK, 8PSK, 16QAM together

% task 2: QPSK of Fig. 2 (Gray) vs Fig. 3 (non-Gray)
berNonGray = sweepSnr('QPSK_NonGray', false, cfg);
plotQpskGrayVsNonGray(R(2).berAwgn, berNonGray, cfg);

%% BFSK (section 1.5)
plotBfskPsd(cfg);
fprintf('Part 1 results saved in %s\n', cfg.resultsDir);
end
