function plotAwgnVsRayleigh(R, cfg)
% AWGN (solid) vs Rayleigh (dashed). Each scheme has its own marker shape so that
% BPSK is still visible when it lies exactly under QPSK (identical BER per bit).
% Note: AWGN curves stop where errors = 0 (zero cannot be drawn on a log axis).
figure('Visible', 'off'); hold on;
for i = 1:length(R)
    s = R(i).scheme;  st = schemeStyle(s);
    semilogy(cfg.snrDB, maskZeros(R(i).berAwgn), ['-' st.marker], 'Color', st.color, ...
        'MarkerSize', st.size, 'LineWidth', 1.2, 'DisplayName', [s ' AWGN']);
    semilogy(cfg.snrDB, maskZeros(R(i).berRay), ['--' st.marker], 'Color', st.color, ...
        'MarkerSize', st.size, 'LineWidth', 1.2, 'DisplayName', [s ' Rayleigh']);
end
set(gca, 'YScale', 'log'); grid on; ylim([1e-5 1]); legend('Location', 'southwest');
xlabel('E_b/N_0 (dB)'); ylabel('BER'); title('AWGN vs Rayleigh fading');
saveFig('awgn_vs_rayleigh', cfg); close;
end
