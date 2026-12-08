function plotBerAll(R, cfg, channel)
% PLOTBERALL  BER of all schemes in R on one plot (channel = 'awgn' | 'rayleigh').
% Simulation = markers only, theory = thin solid line (so the two never hide each other).
figure('Visible', 'off'); hold on;
for i = 1:length(R)
    s = R(i).scheme;  st = schemeStyle(s);
    semilogy(cfg.snrDB, berTheory(s, cfg.snrDB, channel), '-', ...
        'Color', st.color, 'LineWidth', 1, 'DisplayName', [s ' theory']);
    semilogy(cfg.snrDB, maskZeros(berOf(R(i), channel)), st.marker, 'Color', st.color, ...
        'MarkerSize', st.size, 'LineWidth', 1.5, 'DisplayName', [s ' sim']);
end
set(gca, 'YScale', 'log'); grid on; ylim([1e-5 1]); legend('Location', 'southwest');
xlabel('E_b/N_0 (dB)'); ylabel('BER');
title(['BER comparison over ' channelName(channel)]);
saveFig(['ber_all_' channel], cfg); close;
end
