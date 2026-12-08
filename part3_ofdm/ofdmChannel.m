function [rx, H] = ofdmChannel(tx, channelType, N0, cp)
% OFDMCHANNEL  Rayleigh channel + AWGN for OFDM symbols (columns of tx).
%   'flat'      : one Rayleigh fade per OFDM symbol (same for all subcarriers)  H is 1 x F
%   'selective' : every subcarrier faded independently, modelled in the frequency
%                 domain, as specified                                          H is N x F
[~, F] = size(tx);  N = size(tx, 1) - cp;
switch channelType
    case 'flat'
        H = rayleighChannel(1, F);
        faded = tx .* H;
    case 'selective'
        H = rayleighChannel(N, F);
        Xtx = ofdmDemodulate(tx, cp);                % back to the frequency domain
        z   = sqrt(N) * ifft(H .* Xtx, N, 1);
        faded = [z(end-cp+1:end, :); z];             % re-add the cyclic prefix
    otherwise
        error('Unknown channel type: %s', channelType);
end
rx = faded + awgnNoise(size(faded), N0);
end
