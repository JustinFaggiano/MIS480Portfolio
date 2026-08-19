/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for WORK.query, the HSLS:09-style extract produced
   upstream by SchoolDatabaseCleaned (1).sas (see jenner-check/t001_*
   in this same PR). Column names and coding conventions (small
   integer category codes, negative sentinels for missing/skip data)
   match the variables PortfolioPrediction.sas selects and filters on.
   Category counts are kept small (4-5 levels) relative to the sample
   size so the dummy-coded design in PROC LOGISTIC's CLASS statement
   has enough observations per cell to fit. */
data WORK.query;
    input STU_ID X1PAR1EDU X1PAR2EDU X1FAMINCOME X1REGION X4RFDGMJSTEM S2ANYAP S4MAJMAINRSN;
    datalines;
1001 1 1 3 2 0 0 1
1002 1 4 1 1 0 0 1
1003 1 2 5 4 0 0 2
1004 1 2 4 3 1 1 1
1005 3 1 1 4 0 0 2
1006 3 1 4 1 1 1 1
1007 3 2 1 1 0 0 2
1008 2 1 4 3 0 1 3
1009 2 3 3 2 0 1 3
1010 1 2 5 2 0 0 2
1011 2 3 1 2 0 0 2
1012 1 2 5 3 0 0 3
1013 4 2 3 2 0 0 3
1014 3 4 5 4 0 1 1
1015 2 4 1 1 0 0 1
1016 4 1 4 4 1 1 3
1017 1 1 5 3 1 1 1
1018 2 4 1 3 0 0 3
1019 3 2 2 3 0 0 3
1020 1 3 4 1 0 0 2
1021 3 2 1 2 0 0 1
1022 1 2 2 4 0 0 2
1023 4 2 5 2 0 1 2
1024 3 4 5 4 1 0 1
1025 3 1 5 2 1 0 1
1026 1 2 1 1 0 1 1
1027 3 4 2 2 0 1 1
1028 4 2 1 1 1 1 2
1029 4 1 1 1 1 1 3
1030 1 2 2 2 1 1 1
1031 3 4 2 1 1 1 3
1032 1 1 2 2 0 1 2
1033 4 1 2 4 1 0 2
1034 4 3 4 4 1 0 1
1035 1 1 3 1 0 0 3
1036 2 1 5 1 0 0 1
1037 2 4 1 2 1 0 3
1038 3 3 2 3 0 0 2
1039 3 4 3 1 0 0 2
1040 1 1 5 2 0 1 1
1041 1 2 3 3 0 0 2
1042 3 1 5 3 1 0 1
1043 1 2 3 3 0 0 3
1044 3 4 3 1 0 0 3
1045 3 1 1 3 0 0 3
1046 2 4 5 4 1 0 1
1047 2 1 3 2 1 1 1
1048 3 1 3 2 1 0 3
1049 4 2 2 2 1 0 2
1050 3 4 2 3 1 0 3
1051 1 4 2 2 1 1 2
1052 2 2 1 2 1 1 2
1053 1 3 3 4 1 1 1
1054 3 2 5 3 0 0 1
1055 3 3 4 1 1 1 3
1056 1 4 1 2 1 1 2
1057 3 3 1 3 1 1 3
1058 4 3 5 2 0 0 2
1059 4 2 5 3 0 1 3
1060 3 3 2 4 1 1 2
1061 -8 2 3 1 1 1 2
1062 3 4 5 2 1 -9 4
;
run;
