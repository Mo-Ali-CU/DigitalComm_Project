function saveFig(name, cfg, dpi)
% SAVEFIG  save the current figure as PNG in cfg.resultsDir
if nargin < 3, dpi = 130; end
if ~exist(cfg.resultsDir, 'dir'), mkdir(cfg.resultsDir); end
set(gcf, 'PaperPositionMode', 'auto');
print(gcf, fullfile(cfg.resultsDir, [name '.png']), '-dpng', sprintf('-r%d', dpi));
end
