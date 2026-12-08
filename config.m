function cfg = config(part)
% CONFIG  Single place holding every simulation parameter of the project.
%   cfg = config('part1')   AWGN single carrier  (BPSK/QPSK/8PSK/16QAM/BFSK)
%   cfg = config('part2')   Rayleigh flat fading (BPSK/QPSK/16QAM)
%   cfg = config('part3')   OFDM over Rayleigh channels
%
% Naming convention used in the whole project:
%   bits, symbols (tx), r / y (rx), scheme, snrDB, N0, Eb, ber, ser, cfg, R

root = fileparts(mfilename('fullpath'));

% ---- common to all parts ---------------------------------------------
cfg.root = root;
cfg.Eb   = 1;                 % bit energy (every modulator is scaled to Eb = 1)
cfg.seed = 1;                 % random seed (same seed -> same results every run)

switch part
    case 'part1'
        cfg.resultsDir = fullfile(root, 'results', 'part1');
        cfg.schemes    = {'BPSK', 'QPSK', '8PSK', '16QAM', 'BFSK'};
        cfg.nBits      = 120000;
        cfg.snrDB      = -2:1:10;                % SNR = Eb/N0
        % BFSK power spectral density (baseband equivalent signal)
        cfg.psd.Tb          = 1;                 % normalised bit duration
        cfg.psd.samplesPerBit = 32;
        cfg.psd.numFrames   = 200;               % frames averaged
        cfg.psd.bitsPerFrame = 256;
        cfg.psd.nFft        = 4096;

    case 'part2'
        cfg.resultsDir = fullfile(root, 'results', 'part2');
        cfg.schemes    = {'BPSK', 'QPSK', '16QAM'};
        cfg.nBits      = 1e6;
        cfg.snrDB      = 0:2:30;                 % SNR = Eb/N0
        cfg.sps        = 8;                      % samples per symbol (eye diagram)
        cfg.eyeSnrDB   = 15;                     % SNR for eye diagrams / noisy constellations

    case 'part3'
        cfg.resultsDir = fullfile(root, 'results', 'part3');
        cfg.seed       = 3;                      % Part 3 seed
        cfg.schemes    = {'BPSK', '16QAM'};
        cfg.N          = 256;                    % IFFT size / subcarriers
        cfg.cp         = 16;                     % cyclic prefix length
        cfg.snrDB      = 0:2:16;                 % SNR = Es/N0, before fading
        cfg.minFrames  = 10000;
        cfg.maxFrames  = 120000;
        cfg.targetErrors = 400;
        cfg.batch      = 400;                    % OFDM symbols per vectorised batch
        % the 4 required cases (channel x coding)
        cfg.channels   = {'flat', 'selective', 'flat', 'selective'};
        cfg.repetition = [1 1 5 5];              % 1 = no coding, 5 = rate-1/5 repetition
        cfg.labels     = {'Flat, uncoded', 'Selective, uncoded', ...
                          'Flat, repetition 1/5', 'Selective, repetition 1/5'};
        cfg.interleaverRows = 32;                % interleaver is 32 x (L/32)
        % illustrative run for the block-by-block figures
        cfg.stageSeed  = 30;
        cfg.stageFrames = 80;
        cfg.stageSnrDB = 12;

    otherwise
        error('Unknown part: %s', part);
end
end
