function R = runSchemes(cfg, channels)
% RUNSCHEMES  BER/SER sweep of every scheme in cfg.schemes.
%   channels : cell array, any of {'awgn','rayleigh'}
%   R(i) has fields: scheme, berAwgn, serAwgn, berRay, serRay
for i = 1:length(cfg.schemes)
    s = cfg.schemes{i};
    R(i).scheme = s;
    if any(strcmp(channels, 'awgn'))
        [R(i).berAwgn, R(i).serAwgn] = sweepSnr(s, false, cfg);
    end
    if any(strcmp(channels, 'rayleigh'))
        [R(i).berRay, R(i).serRay] = sweepSnr(s, true, cfg);
    end
    fprintf('  %-6s done\n', s);
end
end
