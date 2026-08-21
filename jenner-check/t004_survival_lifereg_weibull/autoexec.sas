/* jenner-check bundle autoexec: t004_survival_lifereg_weibull
   Source: Survival Analysis_Final_Project.sas (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   Substitutes the FINAL.BREAST libname read with an inline sample carrying
   the columns PROC LIFEREG's model statement needs: rfstime, status, hormon. */
options obs=100; /* cap input rows for the captured run */

data BREAST_1;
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
