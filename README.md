# Replication files: Macroeconomic Impacts of the Transition to Net Zero in Small Open Economies: A Case Study for Canada

Tatjana Dahlhaus, Madan Ghosh, Yena Joo, Stephen Murchison, Genevieve Nelson, Rachit Lumb, Jonathan Swarbrick,
Alexander Ueberfeldt, Raven Wheesk, Yinxi Xie and Yang Zhang. Journal of Financial Stability, forthcoming.

Archived at Zenodo: https://doi.org/10.5281/zenodo.25251251

Contact: Tatjana Dahlhaus (tdahlhaus@bank-banque-canada.ca). The views expressed are those of the authors and do not
necessarily reflect those of the Bank of Canada, the Bank of Canada's Governing Council or the Bank of England.

## What this repository contains

The simulation results in the paper come from E-ToTEM, an extension of the Bank of Canada's Terms-of-Trade Economic
Model (ToTEM). The E-ToTEM code cannot be publicly released because of institutional restrictions. This repository 
provides the output database underlying every figure in the paper, including the series from other sources
shown in the figures, and the MATLAB code that draws the figures from it. All numbers reported in the text can be
computed from these series.

    replicate_figures.m    draws all figures from the saved results
    data/paper_data.mat    the series behind Figures 5 to 13 and A.1 (MATLAB tables and one structure)
    data/robustness.mat    the series behind the Appendix D figures
    data/csv/              the same series as CSV files
    code/paper_plots.m     Figures 5 to 13 and A.1
    code/plot_robustness.m Appendix D figures
    figures/               the figures as published

To draw the figures, run `replicate_figures` in MATLAB from this folder. It needs only base MATLAB (R2021a or later);
figures are written as EPS and PDF to `figures/`.

## Units

Unless stated otherwise, series are percent deviations from the no-policy control (the variable names in the tables
describe the content), CPI inflation is in percentage points and the shadow carbon price is in Canadian dollars per tonne
of CO2. In `data/robustness.mat` and the Appendix D CSV files, series are in model units, that is log deviations from the
control and quarterly CPI inflation as a decimal; `code/plot_robustness.m` shows the conversion used in the figures.

## Figures and the series behind them

| figure | file | series in data/paper_data.mat | source |
|---|---|---|---|
| 5 | g_cubed_simulations_1_RR2 | chart1, chart2 | G-Cubed |
| 6 | g_cubed_simulations_2 | chart3 to chart6 | G-Cubed |
| 7 | CA_emissions | chart7 (a), chart8 (b) | ECCC, G-Cubed; E-ToTEM (b) |
| 8 | g_cubed_simulations_3 | chart9, chart10 | E-ToTEM, G-Cubed emission factor |
| 9 | etotem_simulations_1 | chart11 to chart14 | E-ToTEM |
| 10 | etotem_simulations_2 | chart15 to chart18 | E-ToTEM |
| 11 | simple_rule_gaps | LRtradeoff_frontier_*, LRtradeoff_historical_* | E-ToTEM |
| 12 | stab_frontier | var_res | E-ToTEM |
| 13 | simple_rule_inf_gdp | LRtradeoff_inf_cpi, LRtradeoff_ly | E-ToTEM |
| A.1 | row_noneng_com_prices | chart19 | G-Cubed |
| D | robustness_elasticity, robustness_tfp | data/robustness.mat | E-ToTEM |

The E-ToTEM results are for the net-zero 2050 scenario under the estimated historical monetary policy rule, except in
Figures 11 to 13. There, `LRtradeoff_*` hold the same scenario under the simple rule
alpha (inflation gap) + (1 - alpha) (output gap) = 0 for alpha = 0, 0.1, ..., 1 (columns `alpha0` to `alpha1`, with the
historical rule in the last column). `var_res` holds, for each alpha, the variances of quarter-on-quarter CPI inflation
(`pi_vec`), year-on-year CPI inflation (`piyy_vec`) and the output gap (`x_vec`) across 100 stochastic simulations, with
the historical rule in `hist_pi`, `hist_piyy` and `hist_x`. `LRtradeoff_itax_cor` and `LRtradeoff_ly_gap` hold the carbon tax
adjustment and the output gap for the same simulations.

## Data sources

G-Cubed series are from simulations of the G-Cubed multi-country model (McKibbin and Wilcoxen) carried out for this paper.
Historical Canadian CO2 emissions are from Environment and Climate Change Canada's National Inventory Report. The announced
federal fuel charge is from the Government of Canada.

## Citation

These files are provided to allow replication of the figures and results in the paper. Please cite the paper if you use them:

    Dahlhaus, T., Ghosh, M., Joo, Y., Murchison, S., Nelson, G., Lumb, R., Swarbrick, J., Ueberfeldt, A.,
    Wheesk, R., Xie, Y. and Zhang, Y. (2027). Macroeconomic Impacts of the Transition to Net Zero in Small Open Economies:
    A Case Study for Canada. Journal of Financial Stability. [VOLUME, PAGES, DOI]
