function plotSerAll(R, cfg)
% SER (symbol is wrong if any of its bits is wrong) of all schemes over Rayleigh fading
figure('Visible', 'off'); hold on;
for i = 1:length(R)
    st = schemeStyle(R(i).scheme);
    semilogy(cfg.snrDB, maskZeros(R(i).serRay), 'o-', 'Color', st.color, ...
        'LineWidth', 1.5, 'DisplayName', R(i).scheme);
end
set(gca, 'YScale', 'log'); grid on; ylim([1e-5 1]); legend('Location', 'southwest');
xlabel('E_b/N_0 (dB)'); ylabel('SER'); title('SER comparison over Rayleigh fading');
saveFig('ser_all_rayleigh', cfg); close;
end
