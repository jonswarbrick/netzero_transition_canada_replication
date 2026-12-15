function paper_plots(root)
% PAPER_PLOTS  Draw Figures 5 to 13 and Figure A.1 of the paper.
%
% Inputs come from data/paper_data.mat. Figures are written as EPS and PDF
% to figures/.

load(fullfile(root, 'data', 'paper_data.mat'));
outdir = fullfile(root, 'figures');
here = pwd; cd(outdir);
cleanup = onCleanup(@() cd(here));
% epstopdf (TeX Live) is used to convert EPS to PDF when available
setenv('PATH', [getenv('PATH') ':/Library/TeX/texbin:/usr/local/bin:/opt/homebrew/bin:/usr/texbin']);

%% Plot figures
close all;

opt.color_1 = [85, 168, 226]./255;
opt.color_2 = [85, 175, 75]./255;
opt.color_3 = [225, 46, 59]./255;
opt.color_zeroline = [.8,.8,.8];
opt.font_size = 9; 
opt.font = 'CMU Serif';

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 5
opt.plot_size = [100 100 540 170];
h = figure;
t=tiledlayout(1,2,"TileSpacing","compact");
 
nexttile; hold on;
plot([datetime('31-Dec-2021'),datetime('31-Dec-2021')],[-80,100],'k-','LineWidth',1);
plot(chart1.date,chart1.nopolicy, 'color', opt.color_1 ,'LineWidth',1.5)
plot(chart1.date,chart1.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
text(datetime('31-Dec-2008'),80,'Historical', 'Interpreter','latex')
text(datetime('31-Dec-2024'),80,'Projected', 'Interpreter','latex')
title({'a) RoW CO$_2$ Emissions Relative to 2005, \%',''},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
ylim([-80,100]);
 
nexttile; hold on;
plot(chart2.date,chart2.nopolicy, 'color', opt.color_1 ,'LineWidth',1.5);
plot(chart2.date,chart2.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5);
title({'b) RoW Emission-Weighted Shadow Carbon Price,','\,\,\,\, US\$/Tonne CO$_2$'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
 
legendHandle = legend({'No Policy','Net Zero 2050' },'Interpreter','latex','Orientation','horizontal');
legend('boxoff');
legendHandle.Layout.Tile = 'south';

set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
print(h,'g_cubed_simulations_1_RR2','-r300','-depsc')
eps2pdf('g_cubed_simulations_1_RR2');


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 6
opt.plot_size = [100 100 540 310];
h = figure;
t=tiledlayout(2,2,"TileSpacing","compact");
 
nexttile; hold on;
plot(chart3.date,zeros(size(chart3.netzero2050)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart3.date,chart3.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title('a) Foreign Demand for Brown Energy, \%','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';


nexttile; hold on;
plot(chart4.date,chart4.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title('b) RoW Brown Energy Price, \%','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';

nexttile; hold on;
plot(chart5.date,zeros(size(chart5.netzero2050)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart5.date,chart5.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title({'','c) Foreign Demand for Non-Energy Commodity','\,\,\,\,  Exports, \%'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';

nexttile; hold on;
plot(chart5.date,zeros(size(chart5.netzero2050)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart6.date,chart6.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title({'d) Foreign Demand for Non-Commodity','\,\,\,\,  Exports, \%'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';


set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
print(h,'g_cubed_simulations_2','-r300','-depsc')
eps2pdf('g_cubed_simulations_2');


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 7
opt.plot_size = [100 100 480 200];
h = figure;
t=tiledlayout(1,2,"TileSpacing","compact");
 
ax1 = nexttile; hold on;
plot([datetime('31-Dec-2021'),datetime('31-Dec-2021')],[-90,40],'k-','LineWidth',1);
plot(chart7.date,chart7.nopolicy, 'color', opt.color_1 ,'LineWidth',1.5)
plot(chart7.date,chart7.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
plot(chart7.date,-80*ones(size(chart7.netzero2050)), 'r--', 'LineWidth',1)
text(datetime('31-Dec-2008'),20,'Historical', 'Interpreter','latex')
text(datetime('31-Dec-2022'),20,'Projected', 'Interpreter','latex')
text(datetime('31-Dec-2022'),-70,'{2050 Target}', 'Interpreter','latex')
title({''},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
ylim([-90,40]);
legendHandle = legend({'','No Policy','Net Zero 2050' },'Interpreter','latex','Orientation','horizontal','Location','southoutside');
legend('boxoff'); 

ax2 = nexttile; hold on;
zero_vec = zeros(size(chart8.emission_GDP));
temp_blue = chart8.brown_energy_energy_consumption + min(0,chart8.energy_consumption_GDP);
temp_green = temp_blue + chart8.emission_brown_energy;
fill([chart8.date; flipud(chart8.date)], [temp_blue; flipud(temp_green)], opt.color_2, 'EdgeColor', 'none','FaceAlpha',0.4);
fill([chart8.date; flipud(chart8.date)], [min(0,chart8.energy_consumption_GDP); flipud(temp_blue)], opt.color_1, 'EdgeColor', 'none','FaceAlpha',0.4);
fill([chart8.date(1:90); flipud(chart8.date(1:90))], [zeros(90,1); flipud(chart8.energy_consumption_GDP(1:90))], opt.color_3, 'EdgeColor', 'none','FaceAlpha',0.4);
fill([chart8.date(91:end); flipud(chart8.date(91:end))], [zeros(40,1); flipud(chart8.energy_consumption_GDP(91:end))], opt.color_3, 'EdgeColor', 'none','FaceAlpha',0.4);
plot(chart8.date,zeros(size(chart8.emission_GDP)), 'k-' ,'LineWidth',0.5);
plot(chart8.date,chart8.emission_GDP, 'k-' ,'LineWidth',1.5)
title({''},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
legendHandle = legend({'Emissions/Brown Energy','Brown Energy/Energy Consumption','Energy Consumption/GDP','','','Emissions/GDP' },'Interpreter','latex','Orientation','vertical','Location','southoutside');
legend('boxoff');

pos1 = ax1.Position;  % [left bottom width height]
pos2 = ax2.Position;

annotation('textbox', [pos1(1)-0.07, pos1(2)+pos1(4)+0.02, pos1(3)+0.1, 0.05], ...
    'String', 'a) CO$_2$ Emissions in Canada Relative to 2005, \%', ...
    'Interpreter', 'latex', 'FontSize', opt.font_size, ...
    'EdgeColor', 'none', 'HorizontalAlignment', 'left');

annotation('textbox', [pos2(1)-0.02, pos2(2)+pos2(4)+0.02, pos2(3)+0.1, 0.05], ...
    'String', 'b) Emissions reduction decomposition, \% deviation', ...
    'Interpreter', 'latex', 'FontSize', opt.font_size, ...
    'EdgeColor', 'none', 'HorizontalAlignment', 'left');

set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
t.Padding = 'compact';
print(h,'CA_emissions','-r300','-depsc')
eps2pdf('CA_emissions');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 8
opt.plot_size = [100 100 540 180];
h = figure;
t=tiledlayout(1,2,"TileSpacing","compact");
 
nexttile; hold on;
plot(chart9.Date,chart9.announced_carbon_tax, 'color', opt.color_1 ,'LineWidth',1.5)
plot(chart9.Date,chart9.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title({'a) Shadow Carbon Price for Canada,','\,\,\,\,  CAD\$/tonne of CO$_2$'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';

legendHandle = legend({'Announced Carbon Tax','Net Zero 2050' },'Interpreter','latex','Orientation','horizontal');
legend('boxoff');
legendHandle.Layout.Tile = 'south'; 

nexttile; hold on;
plot(chart10.date,zeros(size(chart10.netzero2050)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart10.date,chart10.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5);
title({'b) Real Brown Energy Price (Households), \%',''},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
 

set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
print(h,'g_cubed_simulations_3','-r300','-depsc')
eps2pdf('g_cubed_simulations_3');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 9
opt.plot_size = [100 100 480 370];
h = figure;
t=tiledlayout(2,2,"TileSpacing","compact");
 
nexttile; hold on;
plot(chart11.date,chart11.green, 'color', opt.color_2 ,'LineWidth',1.5)
plot(chart11.date,chart11.brown, 'color', opt.color_3 ,'LineWidth',1.5)
title({'a) Real Energy Price of Brown and Green Energy','\,\,\,\,  (firms), \%'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
legend({'Green','Brown' },'Interpreter','latex','Orientation','horizontal','Location','southoutside');
legend('boxoff');

nexttile; hold on;
plot(chart12.date,chart12.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title({'b) Brown/Green Energy Demand Ratio (firms)',''},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';

nexttile; hold on;
fill([chart13.date; flipud(chart13.date)], [zeros(size(chart13.green_investment)); flipud(chart13.green_investment)], opt.color_2, 'EdgeColor', 'none','FaceAlpha',0.8);
fill([chart13.date; flipud(chart13.date)], [zeros(size(chart13.brown_investment)); flipud(chart13.brown_investment)], opt.color_3, 'EdgeColor', 'none','FaceAlpha',1);
plot(chart13.date,zeros(size(chart13.green_investment)), 'k-' ,'LineWidth',1);
title({'','c) Capital Investment in Green and Brown Energy','\,\,\,\, \%'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
legend({'Green Investment','Brown Investment' },'Interpreter','latex','Orientation','vertical','Location','southoutside');
legend('boxoff');

nexttile; hold on;
plot(chart14.date,chart14.total_investment, 'color', opt.color_2 ,'LineWidth',1.5)
title({'d) Total capital investment, \%',''},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';


set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
t.Padding = 'compact';
print(h,'etotem_simulations_1','-r300','-depsc')
eps2pdf('etotem_simulations_1');


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 10
opt.plot_size = [100 100 510 310];
h = figure;
t=tiledlayout(2,2,"TileSpacing","compact");
 
nexttile; hold on;
plot(chart15.date,chart15.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title('a) Real Effective Exchange Rate, \%','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';


nexttile; hold on;
plot(chart16.date,zeros(size(chart16.energy_exports)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart16.date,chart16.energy_exports, 'color', opt.color_3 ,'LineWidth',1.5)
plot(chart16.date,chart16.total_exports, 'color', opt.color_2 ,'LineWidth',1.5)
title('b) Brown Energy Exports and Total Exports, \%','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
ylim([-8,2])
legend({'','Energy Exports','Total Exports' },'Interpreter','latex','Orientation','horizontal','Location','southoutside');
legend('boxoff');

nexttile; hold on;
plot(chart17.date,chart17.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title('c) Canadian GDP, \%','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';

nexttile; hold on;
plot(chart18.date,zeros(size(chart18.netzero2050)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart18.date,chart18.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title({'d) Canadian CPI Inflation (y/y), ppt'},'Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
ylim([-0.10,0.40]);

set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
t.Padding = 'compact';
print(h,'etotem_simulations_2','-r300','-depsc')
eps2pdf('etotem_simulations_2');


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 11
opt.plot_size = [100 100 280 220];
h = figure;
t=tiledlayout(1,1,"TileSpacing","compact");

nexttile; hold on;
plot(LRtradeoff_frontier_2025_2030.output_gap,LRtradeoff_frontier_2025_2030.inflation, 'color', opt.color_1 ,'LineWidth',1.5);
scatter(LRtradeoff_historical_2025_2030.output_gap,LRtradeoff_historical_2025_2030.inflation,40,  opt.color_3,"filled");
plot(LRtradeoff_frontier_2030_2050.output_gap,LRtradeoff_frontier_2030_2050.inflation, 'color', opt.color_2 ,'LineWidth',1.5);
scatter(LRtradeoff_historical_2030_2050.output_gap,LRtradeoff_historical_2030_2050.inflation,100,  [0,0,0],"filled","pentagram");
%title('a) Inflation Targeting Simple Rule','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,'TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
xlabel('Output gap, \%', 'Interpreter','latex', 'FontSize'   ,opt.font_size);
ylabel('CPI inflation gap (y/y), ppt',  'Interpreter','latex', 'FontSize'   ,opt.font_size);
box off

legendHandle = legend({'2025-2030','2025-2030 (historical rule)','2030-2050','2030-2050 (historical rule)' },'Interpreter','latex','Orientation','vertical');
legend('boxoff');
legendHandle.Layout.Tile = 'south'; 

set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
t.Padding = 'compact';
print(h,'simple_rule_gaps','-r300','-depsc')
eps2pdf('simple_rule_gaps');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 12
plot_data = [ var_res.pi_vec ; var_res.x_vec ; var_res.alpha  ];
[~, idx] = sort(plot_data(2, :));
IT_plot_data = plot_data(:, idx);

if isfield(var_res, 'hist_pi')            % historical-rule point from stabilisation_frontier
    hist_var_pi = var_res.hist_pi;  hist_var_x = var_res.hist_x;
else                                      % value in the original submission
    hist_var_pi = 6.35260573016015e-05;  hist_var_x = 0.00213387922131006;
end

opt.plot_size = [100 100 280 150];
h = figure;
t=tiledlayout(1,1,"TileSpacing","compact");
nexttile; hold on;
plot((IT_plot_data(1,:)), (IT_plot_data(2,:)), 'color', opt.color_1 ,'LineWidth',1.5)
scatter(hist_var_pi,hist_var_x,40,  opt.color_3,"filled");
%plot(sqrt(IT_plot_data(1,:)), sqrt(IT_plot_data(2,:)), 'color', opt.color_1 ,'LineWidth',1.5)
%scatter(sqrt(hist_var_pi),sqrt(hist_var_x),40,  opt.color_3,"filled");
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,'TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
xlabel('CPI Inflation, q/q ($\sigma_\pi^2$)', 'Interpreter','latex', 'FontSize'   ,opt.font_size);
ylabel('Output gap  ($\sigma_y^2$)',  'Interpreter','latex', 'FontSize'   ,opt.font_size);
box off

set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
t.Padding = 'compact';
print(h,'stab_frontier','-r300','-depsc')
eps2pdf('stab_frontier'); 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure 13
opt.plot_size = [100 100 460 150];
h = figure;
t=tiledlayout(1,2,"TileSpacing","compact");

cpi_min = 100*min(table2array(LRtradeoff_inf_cpi(:,2:end)),[],2);
cpi_max = 100*max(table2array(LRtradeoff_inf_cpi(:,2:end)),[],2);

ax1 = nexttile; hold on;
fill([LRtradeoff_inf_cpi.date; flipud(LRtradeoff_inf_cpi.date)], [zeros(size(LRtradeoff_inf_cpi.alpha0)); flipud(100.*((1+LRtradeoff_inf_cpi.alpha0).^4-1))], [0,0,0], 'EdgeColor', 'none','FaceAlpha',0.1);
plot(LRtradeoff_inf_cpi.date,100.*((1+table2array((LRtradeoff_inf_cpi(:,2:12)))).^4-1),'k-');
plot(LRtradeoff_inf_cpi.date,100.*((1+table2array((LRtradeoff_inf_cpi(:,13)))).^4-1),'color',opt.color_3,'LineWidth',1.5)
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
title('a) CPI Inflation Rates q/q, ppt','Interpreter','latex')
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';

ax2 = nexttile; hold on;
fill([LRtradeoff_ly.date; flipud(LRtradeoff_ly.date)], [100.*(LRtradeoff_ly.alpha1); flipud(100.*LRtradeoff_ly.alpha0)], [0,0,0], 'EdgeColor', 'none','FaceAlpha',0.1);
plot(LRtradeoff_ly.date,100.*table2array(LRtradeoff_ly(:,2:12)),'k-');
plot(LRtradeoff_ly.date,100.*table2array(LRtradeoff_ly(:,13)),'color',opt.color_3,'LineWidth',1.5)
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
title('b) Canadian GDP, \%','Interpreter','latex')
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';


set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
t.Padding = 'compact';
print(h,'simple_rule_inf_gdp','-r300','-depsc')
eps2pdf('simple_rule_inf_gdp');


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figure A.1
opt.plot_size = [100 100 280 170];
h = figure;
t=tiledlayout(1,1,"TileSpacing","compact");
nexttile; hold on;
plot(chart19.date,zeros(size(chart19.netzero2050)), 'color', opt.color_zeroline ,'LineWidth',1);
plot(chart19.date,chart19.netzero2050, 'color', opt.color_2 ,'LineWidth',1.5)
title('RoW Non-Energy Commodity Prices, \%','Interpreter','latex')
set( gca , 'FontName','CMU Serif', 'TickLabelInterpreter','latex', 'FontSize'   ,opt.font_size ,  'YAxisLocation', 'right','TitleHorizontalAlignment','left' );
xaxisproperties= get(gca,'XAxis');xaxisproperties.TickLabelInterpreter = 'latex';
yaxisproperties= get(gca,'YAxis');yaxisproperties.TickLabelInterpreter = 'latex';
set(h, 'WindowStyle', 'Normal','Position',opt.plot_size)
set(findall(gcf,'-property','FontSize'),'FontSize', opt.font_size);
h.PaperUnits = 'points';
h.PaperPosition = opt.plot_size;
t.Padding = 'compact';
print(h,'row_noneng_com_prices','-r300','-depsc')
eps2pdf('row_noneng_com_prices');



%% Functions
end

function eps2pdf(name)
% convert name.eps to name.pdf with epstopdf; fall back to MATLAB's own PDF export
[status, ~] = system(['epstopdf ' name '.eps']);
if status ~= 0
    warning('paper_plots:epstopdf', 'epstopdf not found; writing %s.pdf with exportgraphics', name);
    exportgraphics(gcf, [name '.pdf'], 'ContentType', 'vector');
end
end
