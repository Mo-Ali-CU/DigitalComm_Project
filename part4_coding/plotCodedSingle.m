function plotCodedSingle(c, ber, theory, uncoded, cfg, file)
% simulated vs theoretical BER of one coded system, with the uncoded reference
figure('Visible', 'off');
semilogy(c.snrDB, maskZeros(ber), 'bo-', c.snrDB, theory, 'r--', c.snrDB, uncoded, 'k:', 'LineWidth', 1.4);
grid on; ylim([1e-6 1]); xlabel('E_b/N_0 (dB)'); ylabel('BER');
legend(['Simulated (' codeLabel(c) ')'], ['Theory (' codeLabel(c) ')'], ['Uncoded ' c.scheme], ...
       'Location', 'southwest');
title(c.name);
saveFig(file, cfg); close;
end

function s = codeLabel(c)
s = sprintf('%d,%d', c.n, c.k);
end
