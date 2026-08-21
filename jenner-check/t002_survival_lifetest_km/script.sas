/* jenner-check bundle: t002_survival_lifetest_km
   Adapted from Survival Analysis_Final_Project.sas, lines ~106-129
   (vahanboyajyan/SAS_Coding_Examples-from-Projects).
   Only change from upstream: FINAL.BREAST -> work.final_breast (see autoexec.sas). */

/*******************************************
 * Graphical approach for PH assumption    *
 *******************************************/

/*For Hormon therapy*/
/*Gaining more control by creating an output dataset that contains the
survival estimates (called survival) using OUTSURV=*/
proc lifetest data = work.final_breast method = km outsurv = one;
	time rfstime*status(0);
	strata hormon;
	title "KM Curves for hormon therapy";
run;

/*Creating a new dataset that takes the log-log*/
data work.one_new;
set work.one;
lls = -log(-log(survival));
run;

proc print data=work.one_new;
title "Log-log survival values by hormon therapy";
run;
