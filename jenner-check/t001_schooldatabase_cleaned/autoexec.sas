/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for WORK.IMPORT, the HSLS:09-style extract that
   SchoolDatabaseCleaned (1).sas expects to already exist in WORK
   (originally produced via SAS Studio's interactive PROC IMPORT of a
   restricted-use extract, which is not part of this repo). Column
   names and coding conventions (small integer codes, negative
   sentinels for missing/skip) match the variables the script selects. */
data WORK.IMPORT;
    input STU_ID X1PAR1EDU X1PAR2EDU X1FAMINCOME X1REGION X4RFDGMJSTEM S2ANYAP S4MAJMAINRSN
          OTHERVAR1 OTHERVAR2;
    datalines;
1001 3 4 7 1 1 1 2 5 12
1002 5 5 9 2 0 0 4 3 8
1003 2 -8 4 3 1 1 1 7 15
1004 6 6 11 4 1 1 3 2 9
1005 1 2 2 1 0 0 5 6 3
1006 4 4 8 2 -9 1 2 4 11
1007 7 7 12 3 1 0 6 1 6
1008 3 3 6 4 0 1 1 5 10
1009 5 6 10 1 1 1 4 3 7
1010 2 1 3 2 0 0 2 8 4
1011 6 5 9 3 1 1 7 2 13
1012 4 4 7 4 0 0 3 6 5
1013 1 1 1 1 1 -8 5 9 2
1014 8 8 13 2 1 1 6 1 14
1015 3 2 5 3 0 0 1 7 6
1016 5 5 9 4 1 1 4 3 9
1017 2 3 4 1 0 0 2 8 3
1018 7 6 11 2 1 1 6 2 12
1019 4 4 8 3 0 0 3 5 7
1020 6 7 12 4 1 1 5 1 10
1021 3 3 6 1 0 1 1 6 4
1022 5 4 8 2 1 0 4 3 9
1023 1 2 2 3 0 0 5 8 2
1024 6 6 10 4 1 1 3 2 11
1025 4 5 9 1 0 1 2 4 6
1026 2 2 3 2 1 0 6 7 5
1027 7 7 13 3 1 1 5 1 13
1028 3 4 7 4 0 0 1 5 8
1029 5 5 9 1 1 1 4 3 10
1030 4 3 6 2 0 0 2 6 5
;
run;
