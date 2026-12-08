function finishPart3(BER, errors, bitsTested, cfg)
% FINISHPART3  plot the BER curves, save the results and the block-by-block figures.
snrDB = cfg.snrDB;
plotOfdmBer(BER, cfg);
if ~exist(cfg.resultsDir, 'dir'), mkdir(cfg.resultsDir); end
save(fullfile(cfg.resultsDir, 'BER.mat'), 'snrDB', 'BER', 'errors', 'bitsTested');
plotOfdmStages(cfg);                 % signal snapshots after each main block
fprintf('\nResults saved in %s\n', cfg.resultsDir);
end
