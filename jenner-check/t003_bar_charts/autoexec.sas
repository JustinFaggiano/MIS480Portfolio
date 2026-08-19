/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for predicted_values, the OUTPUT OUT= dataset produced
   upstream by PortfolioPrediction.sas's PROC LOGISTIC step (see
   jenner-check/t002_* in this same PR). Columns/coding match what
   BarCharts.sas groups and plots: X4RFDGMJSTEM (STEM-major indicator,
   used as the GROUP= series) and predicted_probability (the fitted
   probability), alongside the three predictors charted on the X axis. */
data predicted_values;
    input S4MAJMAINRSN S2ANYAP X1PAR2EDU X4RFDGMJSTEM predicted_probability;
    datalines;
2 1 1 1 0.115193
3 0 2 0 0.083746
4 0 2 1 0.131642
1 0 2 1 0.617563
5 1 1 0 0.92863
5 0 3 0 0.427225
5 1 2 0 0.14275
3 0 1 0 0.557931
4 1 3 0 0.469042
3 1 2 1 0.764942
1 1 4 0 0.837624
3 0 1 1 0.51074
3 0 4 0 0.429529
5 1 3 0 0.675766
5 1 1 1 0.805971
4 0 1 1 0.708043
5 1 3 1 0.694965
1 1 3 1 0.201244
4 0 2 0 0.74141
2 1 4 0 0.875135
1 0 4 1 0.41148
2 1 3 1 0.685757
4 0 2 1 0.124686
2 0 1 0 0.486466
3 1 1 0 0.181109
5 1 2 1 0.671444
4 1 4 0 0.409081
4 1 1 0 0.221549
4 0 1 0 0.356048
1 0 2 0 0.532957
5 0 1 1 0.836899
2 1 3 1 0.592051
1 0 4 1 0.943792
4 1 3 1 0.127296
3 1 4 0 0.79597
5 0 2 0 0.905887
2 0 3 1 0.930651
3 1 2 0 0.370127
5 1 2 0 0.601905
2 1 2 0 0.229926
;
run;
