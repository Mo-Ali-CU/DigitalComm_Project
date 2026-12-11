function plotBchCompare(codes, ber, theory, uncoded, cfg)
% (255,131) BCH with 16-QAM (codes(1)) and with QPSK (codes(2)); simulation, theory, uncoded
snr = codes(1).snrDB;
figure('Visible', 'off');
semilogy(snr, maskZeros(ber{1}), 'mo-', snr, theory{1}, 'm--', ...
         snr, maskZeros(ber{2}), 'rs-', snr, theory{2}, 'r--', ...
         snr, uncoded{1}, 'm:', snr, uncoded{2}, 'r:', 'LineWidth', 1.4);
grid on; ylim([1e-6 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER');
legend('16-QAM+BCH sim', '16-QAM+BCH theory', 'QPSK+BCH sim', 'QPSK+BCH theory', ...
       'Uncoded 16-QAM', 'Uncoded QPSK', 'Location', 'southwest');
title('(255,131) BCH: 16-QAM vs QPSK');
saveFig('part4_bch_16qam_vs_qpsk', cfg); close;
end
