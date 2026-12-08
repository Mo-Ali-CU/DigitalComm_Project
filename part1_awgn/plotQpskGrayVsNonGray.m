function plotQpskGrayVsNonGray(berGray, berNonGray, cfg)
% Task 1.4 (bullet 3): QPSK Fig. 2 (Gray) vs QPSK Fig. 3 (non-Gray) over AWGN.
% Gray coding: neighbouring points differ in 1 bit -> BER = BPSK BER.
% Non-Gray   : neighbouring points can differ in 2 bits -> BER is worse.
figure('Visible', 'off');
semilogy(cfg.snrDB, maskZeros(berGray), 'ro', 'LineWidth', 1.5); hold on;
semilogy(cfg.snrDB, maskZeros(berNonGray), 'ks-', 'LineWidth', 1.5);
semilogy(cfg.snrDB, berTheory('QPSK', cfg.snrDB, 'awgn'), 'b-', 'LineWidth', 1.5);
grid on; ylim([1e-5 1]);
xlabel('E_b/N_0 (dB)'); ylabel('BER');
title('QPSK: Gray (Fig. 2) vs. Non-Gray (Fig. 3)');
legend('QPSK Fig. 2 (Gray)', 'QPSK Fig. 3 (Non-Gray)', 'Theoretical QPSK (Gray)', 'Location', 'southwest');
saveFig('qpsk_gray_vs_nongray', cfg); close;
end
