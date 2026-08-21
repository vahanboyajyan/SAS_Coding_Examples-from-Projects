/* jenner-check bundle autoexec: t005_survival_univariate
   Source: Survival Analysis_Final_Project.sas (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   Substitutes the FINAL.BREAST libname read with an inline sample carrying
   the rfstime column PROC UNIVARIATE examines. */
options obs=100; /* cap input rows for the captured run */

data BREAST_1;
  input rfstime;
  datalines;
1200
800
450
1600
1000
300
1900
700
200
1500
950
400
1300
1750
850
;
run;
