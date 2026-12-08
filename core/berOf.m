function v = berOf(Ri, channel)
% BEROF  pick the simulated BER vector of one scheme for the given channel
if strcmp(channel, 'awgn'), v = Ri.berAwgn; else, v = Ri.berRay; end
end
