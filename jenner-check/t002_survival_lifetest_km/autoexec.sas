/* jenner-check bundle autoexec: t002_survival_lifetest_km
   Source: Survival Analysis_Final_Project.sas (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   Substitutes the FINAL.BREAST libname read (hardcoded Windows path in the original)
   with an inline sample carrying the same columns used by PROC LIFETEST:
   rfstime (time), status (event/censor), hormon (strata). */
options obs=100; /* cap input rows for the captured run */

data work.final_breast;
  input hormon rfstime status;
  datalines;
0 1200 1
1  800 1
0  450 1
1 1600 0
0 1000 1
1  300 1
0 1900 0
1  700 1
0  200 1
1 1500 0
0  950 1
1  400 1
0 1300 1
1 1750 0
0  850 1
;
run;
