function runPart2()
% RUNPART2  BER of BPSK, QPSK and 16QAM over Rayleigh flat fading (project part 2).
%   y = (hr + j*hi)*x + (nc + j*ns), channel known at the receiver (inversion),
%   hard decision, SNR = Eb/N0.
cfg = config('part2');
fprintf('PART 2: single carrier over Rayleigh flat fading\n');

R = runSchemes(cfg, {'awgn', 'rayleigh'});       % both channels (AWGN is the reference)

plotRayleighCheck(cfg);                          % channel statistics check
plotConstellations(cfg);                         % tx / rx / equalised constellations
plotEyeDiagrams(cfg);                            % eye diagrams
plotBerEach(R, cfg, 'rayleigh');                 % sim vs theory, one figure per scheme
plotBerAll(R, cfg, 'rayleigh');                  % all schemes together
plotAwgnVsRayleigh(R, cfg);                      % cost of fading
plotSerAll(R, cfg);                              % symbol error rate
fprintf('Part 2 results saved in %s\n', cfg.resultsDir);
end
