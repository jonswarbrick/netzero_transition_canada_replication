function plot_robustness(root)
% PLOT_ROBUSTNESS  Draw the Appendix D figures from data/robustness.mat.
%
% res.elasticity: net-zero-2050 paths for elasticities of substitution between
% green and brown energy of 1.01 (baseline), 1.8 and 3 (columns).
% res.tfp: baseline and annual green-energy TFP growth 1.5% higher (columns).
% Series are deviations from the no-policy control in model units (log
% deviations; inf_cpi is quarterly CPI inflation as a decimal), 2018Q3-2050Q4.

load(fullfile(root, 'data', 'robustness.mat'), 'res');
q = char(res.dates);                                         % e.g. '2018Q3'
date = dateshift(datetime(str2num(q(:, 1:4)), 3*str2num(q(:, 6)), 1), 'end', 'month'); %#ok<ST2NM>
yy = @(x) 100*filter(ones(4,1), 1, fillmissing(x, 'constant', 0));    % y/y CPI inflation, ppt
col = {[85, 175, 75]/255, [85, 168, 226]/255, [225, 46, 59]/255};     % baseline in green
figdir = fullfile(root, 'figures');

% Energy substitution
e = res.elasticity;
panels = {100*e.eng_com_linv, 'a) Green Energy Investment, \%'; 100*e.lx, 'b) Total Exports, \%'; ...
          100*e.ly, 'c) Canadian GDP, \%'; yy(e.inf_cpi), 'd) Canadian CPI Inflation (y/y), ppt'};
labels = arrayfun(@(x) sprintf('Elasticity = %g', x), res.elast, 'UniformOutput', false);
labels{1} = [labels{1} ' (baseline)'];
draw(panels, date, col, labels, [2 2], [100 100 510 330], fullfile(figdir, 'robustness_elasticity'));

% Green-energy TFP growth
t = res.tfp;
panels = {100*t.ly, 'a) Canadian GDP, \%'; yy(t.inf_cpi), 'b) Canadian CPI Inflation (y/y), ppt'};
draw(panels, date, col, {'Baseline', 'Green energy TFP growth +1.5\% per year'}, [1 2], [100 100 510 190], ...
    fullfile(figdir, 'robustness_tfp'));
end

function draw(panels, date, col, labels, layout, sz, file)
% multi-panel figure in the style of paper_plots
fs = 9;
h = figure;
t = tiledlayout(layout(1), layout(2), 'TileSpacing', 'compact');
for i = 1:size(panels, 1)
    nexttile; hold on;
    X = panels{i, 1};
    plot(date, zeros(size(date)), 'color', [.8 .8 .8], 'LineWidth', 1, 'HandleVisibility', 'off');
    for k = size(X, 2):-1:1                  % baseline drawn last, on top
        plot(date, X(:, k), 'color', col{k}, 'LineWidth', 1.5, 'DisplayName', labels{k});
    end
    title(panels{i, 2}, 'Interpreter', 'latex');
    set(gca, 'FontName', 'CMU Serif', 'TickLabelInterpreter', 'latex', 'FontSize', fs, ...
        'YAxisLocation', 'right', 'TitleHorizontalAlignment', 'left');
    xlim([date(1) date(end)]);
end
lg = legend(get(gca, 'Children'), 'Interpreter', 'latex', 'Orientation', 'horizontal', 'FontSize', fs);
lg.Layout.Tile = 'south'; legend('boxoff');
set(h, 'WindowStyle', 'Normal', 'Position', sz);
set(findall(h, '-property', 'FontSize'), 'FontSize', fs);
h.PaperUnits = 'points'; h.PaperPosition = sz;
t.Padding = 'compact';
print(h, file, '-r300', '-depsc');
setenv('PATH', [getenv('PATH') ':/Library/TeX/texbin:/usr/local/bin:/opt/homebrew/bin']);
[status, ~] = system(['epstopdf "' file '.eps"']);
if status ~= 0, exportgraphics(h, [file '.pdf'], 'ContentType', 'vector'); end
end
