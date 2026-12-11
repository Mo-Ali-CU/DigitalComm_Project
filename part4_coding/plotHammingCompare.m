function plotHammingCompare(codes, ber, uncoded, cfg)
% both Hamming codes and uncoded BPSK on one plot
figure('Visible', 'off');
semilogy(codes(1).snrDB, maskZeros(ber{1}), 'bo-', codes(2).snrDB, maskZeros(ber{2}), 'gs-', ...
         codes(1).snrDB, uncoded, 'k:', 'LineWidth', 1.4);
grid on; ylim([1e-6 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER');
legend(sprintf('(%d,%d)', codes(1).n, codes(1).k), sprintf('(%d,%d)', codes(2).n, codes(2).k), ...
       'Uncoded BPSK', 'Location', 'southwest');
title('Hamming codes vs uncoded BPSK');
saveFig('part4_hamming_compare', cfg); close;
end
