function plotOfdmBer(BER, cfg)
% PLOTOFDMBER  Two panels (one per modulation), four required curves in each.
figure('Color', 'w', 'Visible', 'off', 'Position', [100 100 750 830]);
styles = {'-o', '--s', '-^', '--d'};
colors = [0 .3 .6; .8 .25 0; .1 .45 .15; .5 .15 .65];
for m = 1:numel(cfg.schemes)
    subplot(2, 1, m); hold on;
    for c = 1:numel(cfg.labels)
        values = squeeze(BER(m,c,:)).';
        if any(values == 0)
            warning('Zero errors: increase maxFrames before interpreting the curve.');
        end
        semilogy(cfg.snrDB, maskZeros(values), styles{c}, 'Color', colors(c,:), ...
            'LineWidth', 1.3, 'MarkerSize', 5);
    end
    set(gca, 'YScale', 'log', 'FontSize', 11); grid on;
    xlabel('SNR, E_s/N_0 (dB)'); ylabel('Bit error rate');
    title(displayName(cfg.schemes{m}));
    legend(cfg.labels, 'Location', 'southwest', 'FontSize', 10);
    xlim([cfg.snrDB(1), cfg.snrDB(end)]); ylim([1e-7 0.5]);
end
saveFig('BER', cfg, 300);
close;
end
