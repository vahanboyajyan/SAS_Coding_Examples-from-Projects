/* jenner-check bundle: t003_survival_phreg_cox
   Adapted from Survival Analysis_Final_Project.sas, lines ~336-347 & 385-390
   (vahanboyajyan/SAS_Coding_Examples-from-Projects). No changes beyond the
   data substitution performed in autoexec.sas. */

/***************************************
*    Semiparametric models (Cox PH)    *
****************************************/

/*COX PH model including all covariates*/
proc phreg data = BREAST_1;
class meno er_cat pgr_cat age_cat nodes_cat size_cat grade;
model rfstime*status(0) = hormon meno grade age_cat nodes_cat size_cat er_cat pgr_cat / rl ;
title "Cox PH Model with hormon age meno size grade nodes pgr er";
run;

/*COX PH model unadjusted*/
proc phreg data = BREAST_1;
model rfstime*status(0) = hormon / rl ;
title "Cox PH Model with hormon ";
run;
