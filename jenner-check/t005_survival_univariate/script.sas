/* jenner-check bundle: t005_survival_univariate
   Adapted from Survival Analysis_Final_Project.sas, line ~74-76
   (vahanboyajyan/SAS_Coding_Examples-from-Projects).
   Only change from upstream: BREAST_1 built inline instead of derived from
   FINAL.BREAST (see autoexec.sas). */

proc univariate data = Breast_1;
var rfstime;
run;
