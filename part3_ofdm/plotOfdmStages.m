function plotOfdmStages(cfg)
% PLOTOFDMSTAGES  Signal snapshots after each main block of the OFDM link.
% Separate illustrative run: coded link, cfg.stageSnrDB, cfg.stageFrames OFDM symbols.
%   <scheme>_TX.png : 1 bits, 2 coding, 3 interleaver, 4 mapper, 5 IFFT, 6 cyclic prefix
%   <scheme>_RX.png : 7 channel, 8 channel output, 9 FFT, 10 equalizer, 11 demapper, 12 decoder
rng(cfg.stageSeed);
N = cfg.N;  cp = cfg.cp;  F = cfg.stageFrames;  R = 5;
N0 = 10^(-cfg.stageSnrDB/10);
stageErrors = zeros(numel(cfg.schemes), 2);  stageBits = zeros(numel(cfg.schemes), 1);

for m = 1:numel(cfg.schemes)
    scheme = cfg.schemes{m};  name = displayName(scheme);
    k = bitsPerSymbol(scheme);  L = N*k;  K = floor(L/R);
    p = interleaveIndex(L, cfg.interleaverRows);

    % ---- transmitter -------------------------------------------------
    b           = randi([0 1], K, F);
    coded       = repetitionEncode(b, R, L);
    interleaved = coded(p, :);
    X           = ofdmMap(interleaved, scheme);
    [tx, x]     = ofdmModulate(X, cp);
    % verify every receiver operation without fading or noise
    assert(max(max(abs(fft(x, N, 1)/sqrt(N) - X))) < 1e-10);
    assert(isequal(tx(1:cp, :), x(end-cp+1:end, :)));
    clean = zeros(L, F);  clean(p, :) = ofdmDemap(X, scheme);
    assert(isequal(repetitionDecode(clean, R, K), logical(b)));

    stageFigure();
    subplot(3,2,1); bitPlot(b(:,1), 40);           title('1  Input information bits');
    subplot(3,2,2); bitPlot(coded(:,1), 80);       title('2  Repetition coding and padding');
    subplot(3,2,3); bitPlot(interleaved(:,1), 80); title('3  Interleaver output');
    subplot(3,2,4); constellation(unique(X(:)));   title('4  Mapper output');
    subplot(3,2,5); plot(0:N-1, real(x(:,1)), 0:N-1, imag(x(:,1)), 'LineWidth', 0.9);
    xlabel('Time sample'); ylabel('Amplitude'); title('5  IFFT output');
    legend('Real', 'Imaginary', 'Location', 'best');
    subplot(3,2,6); plot(0:N+cp-1, real(tx(:,1)), 'LineWidth', 0.9); hold on;
    plot(0:cp-1, real(tx(1:cp,1)), 'r', 'LineWidth', 1.8);
    xlabel('Time sample'); ylabel('Real amplitude'); title('6  Cyclic prefix added');
    legend('Transmitted signal', '16-sample prefix', 'Location', 'best');
    finishStage([name '_TX'], cfg);

    % ---- both channels use the same transmitted information bits ------
    chan = {'flat', 'selective'};
    rx = cell(1,2); H = rx; Y = rx; Z = rx; hard = rx; decoded = rx;
    for c = 1:2
        [rx{c}, H{c}] = ofdmChannel(tx, chan{c}, N0, cp);
        if c == 1, H{c} = repmat(H{c}, N, 1); end         % same gain on every subcarrier
        Y{c} = ofdmDemodulate(rx{c}, cp);
        Z{c} = equalize(Y{c}, H{c});
        hard{c} = zeros(L, F);  hard{c}(p, :) = ofdmDemap(Z{c}, scheme);
        decoded{c} = repetitionDecode(hard{c}, R, K);
        stageErrors(m, c) = nnz(decoded{c} ~= b);
    end
    stageBits(m) = numel(b);
    fprintf('%s stage demo at %d dB: flat %d/%d, selective %d/%d errors\n', name, ...
        cfg.stageSnrDB, stageErrors(m,1), numel(b), stageErrors(m,2), numel(b));

    % ---- channel and receiver ----------------------------------------
    stageFigure();
    subplot(3,2,1); plot(0:N-1, abs(H{1}(:,1)), 'LineWidth', 1.3); hold on;
    plot(0:N-1, abs(H{2}(:,1)), 'LineWidth', 0.9);
    xlabel('Subcarrier index'); ylabel('|H|'); title('7  Channel fading magnitudes');
    legend('Flat', 'Selective', 'Location', 'best');
    subplot(3,2,2); plot(0:79, real(tx(1:80,1)), 'LineWidth', 1); hold on;
    plot(0:79, real(rx{2}(1:80,1)), 'LineWidth', 0.9);
    xlabel('Time sample'); ylabel('Real amplitude'); title('8  Channel output with noise');
    legend('Transmitted', 'Received selective', 'Location', 'best');
    subplot(3,2,3); constellation(Y{2}(:)); title('9  Prefix removed and FFT applied');
    subplot(3,2,4); constellation(Z{2}(:)); hold on;
    ideal = unique(X(:)); plot(real(ideal), imag(ideal), 'rx', 'MarkerSize', 9, 'LineWidth', 1.5);
    xlim([-2.2 2.2]); ylim([-2.2 2.2]);
    title('10  Equalization output');
    legend('Received selective', 'Ideal points', 'Location', 'best');
    subplot(3,2,5); t = 1:40;
    stairs(t, coded(t,1), 'LineWidth', 1.3); hold on;
    plot(t, hard{2}(t,1), 'rx', 'MarkerSize', 5);
    xlabel('Bit index'); ylabel('Bit value'); ylim([-0.2 1.2]);
    title('11  Demapped and deinterleaved bits');
    legend('Sent coded bits', 'Detected selective', 'Location', 'best');
    subplot(3,2,6); t = 1:min(40, K);
    stairs(t, b(t,1), 'LineWidth', 1.3); hold on;
    plot(t, decoded{1}(t,1), 'o', 'MarkerSize', 5);
    plot(t, decoded{2}(t,1), 'rx', 'MarkerSize', 5);
    xlabel('Information bit index'); ylabel('Bit value'); ylim([-0.2 1.2]);
    title('12  Padding removed and majority decoded');
    legend('Original', 'Flat decoded', 'Selective decoded', 'Location', 'best');
    finishStage([name '_RX'], cfg);
end
save(fullfile(cfg.resultsDir, 'Stages.mat'), 'stageErrors', 'stageBits');
end

function stageFigure()
figure('Color', 'w', 'Visible', 'off', 'Position', [60 60 950 1000]);
end

function bitPlot(b, count)
count = min(count, numel(b));
stairs(1:count, b(1:count), 'LineWidth', 1.1);
xlabel('Bit index'); ylabel('Bit value'); ylim([-0.2 1.2]);
end

function constellation(z)
if numel(z) <= 16
    plot(real(z), imag(z), 'o', 'MarkerSize', 7, 'MarkerFaceColor', [0 .3 .6]);
else
    plot(real(z), imag(z), '.', 'MarkerSize', 3);
end
xlabel('In-phase amplitude'); ylabel('Quadrature amplitude'); axis equal;
if numel(z) <= 16, xlim([-1.4 1.4]); ylim([-1.4 1.4]); end
end

function finishStage(name, cfg)
% white axes, dark labels, grid; then save the figure
ax = findall(gcf, 'Type', 'axes');
for i = 1:numel(ax)
    if strcmp(get(ax(i), 'Tag'), 'legend'), continue; end     % (Octave lists legends as axes)
    set(ax(i), 'Color', 'w', 'XColor', 'k', 'YColor', 'k', 'FontSize', 11); grid(ax(i), 'on');
end
saveFig(name, cfg, 250);
close;
end
