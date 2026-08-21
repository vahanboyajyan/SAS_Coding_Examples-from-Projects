/* jenner-check bundle: t004_survival_lifereg_weibull
   Adapted from Survival Analysis_Final_Project.sas, lines ~464-474
   (vahanboyajyan/SAS_Coding_Examples-from-Projects).
   Only change from upstream: BREAST_1 built inline instead of derived from
   FINAL.BREAST (see autoexec.sas) — the unadjusted Weibull model needs only
   hormon/rfstime/status. */

/*Parametric Models*/
/*Unudjusted Weibull model*/
proc lifereg data = BREAST_1;
model rfstime*status(0)=hormon  / dist = Weibull;
title "Weibull Survival Model no adjustment";
run;
