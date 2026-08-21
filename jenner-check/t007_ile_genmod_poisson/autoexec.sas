/* jenner-check bundle autoexec: t007_ile_genmod_poisson
   Source: ILE_Final_Publication_SAS Coding (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   Substitutes the FINAL.FINAL_MISSING dataset (built upstream from merged
   NHANES XPT transport files via hardcoded Windows libnames) with an inline
   sample carrying the columns the unadjusted robust-Poisson GEE model reads:
   SEQN (subject id for REPEATED), DIAB_STATUS, DMFT_CAT, WTMEC7YR (weight). */
options obs=100; /* cap input rows for the captured run */

proc format;
value DIAB_STATUS
1= "Diabetes"
2= "Prediabetes"
3= "No diabates";
run;

data work.final_missing;
  input SEQN DIAB_STATUS DMFT_CAT WTMEC7YR;
  format DIAB_STATUS DIAB_STATUS.;
  datalines;
1001 1 1 5200.4
1002 2 0 6100.1
1003 1 1 4800.9
1004 3 0 5900.3
1005 2 1 5300.7
1006 3 0 6200.5
1007 1 1 4700.2
1008 2 0 5850.6
1009 3 0 6000.1
1010 1 1 5100.8
1011 2 1 5950.2
1012 3 0 6300.4
1013 1 0 5400.6
1014 2 1 5700.9
1015 3 0 6100.3
;
run;
