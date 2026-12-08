function plotBerEach(R, cfg, channel)
% PLOTBEREACH  one figure per scheme: simulation (markers) vs theory (line)
for i = 1:length(R)
    s = R(i).scheme;  st = schemeStyle(s);
    figure('Visible', 'off');
    semilogy(cfg.snrDB, maskZeros(berOf(R(i), channel)), 'o', 'Color', st.color, 'LineWidth', 1.5); hold on;
    semilogy(cfg.snrDB, berTheory(s, cfg.snrDB, channel), '-', 'Color', st.color, 'LineWidth', 1.5);
    grid on; ylim([1e-5 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER');
    title([s ' BER over ' channelName(channel)]); legend('Simulation', 'Theory');
    saveFig(['ber_' s '_' channel], cfg); close;
end
end
