function n = channelName(channel)
% CHANNELNAME  text used in titles
if strcmp(channel, 'awgn'), n = 'AWGN channel'; else, n = 'Rayleigh flat fading'; end
end
