/* jenner-check bundle: t007_ile_genmod_poisson
   Adapted from "ILE_Final_Publication_SAS Coding", lines ~732-746
   (vahanboyajyan/SAS_Coding_Examples-from-Projects).
   Only change from upstream: FINAL.FINAL_MISSING -> work.final_missing, and
   the WHERE clause (age_exclude=0 and MISS_ANY=0) is dropped since those
   exclusion flags aren't part of this trimmed sample (see autoexec.sas). */

/*Progressive Adjustment for the relationship between Diabetes and Caries*/
/*Model 0 - Unadjusted (Crude)*/

proc genmod data=work.final_missing;
class SEQN DIAB_STATUS (ref="No diabates");
model DMFT_CAT = DIAB_STATUS/ dist=poisson link=log;
weight WTMEC7YR;
repeated subject=SEQN/type=unstr;
estimate 'PR Diabetes vs No Diabetes' DIAB_STATUS 1 0 -1 / exp;
estimate 'PR Prediabetes vs No Diabetes' DIAB_STATUS 0 1 -1 / exp;
output out=preds p=pred l=lower u=upper;
title "Unadjusted model";
run;
