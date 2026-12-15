%% REPLICATE_FIGURES  Draw the figures of the paper from the saved simulation results
%
% Run from this folder. Reads data/paper_data.mat and data/robustness.mat and
% writes the figures (EPS and PDF) to figures/. Needs only base MATLAB
% (R2021a or later, for tiledlayout and exportgraphics); epstopdf is used
% for the PDFs when it is on the path.

root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'code'));
paper_plots(root);         % Figures 5 to 13 and A.1
plot_robustness(root);     % Appendix D
fprintf('Figures written to %s\n', fullfile(root, 'figures'));
