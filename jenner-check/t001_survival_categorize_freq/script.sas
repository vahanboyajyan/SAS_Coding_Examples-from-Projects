/* jenner-check bundle: t001_survival_categorize_freq
   Adapted from Survival Analysis_Final_Project.sas, lines ~3-72
   (vahanboyajyan/SAS_Coding_Examples-from-Projects).
   Only change from upstream: FINAL.BREAST -> work.final_breast (see autoexec.sas). */

/**************************************
*     Variable Operationalization     *
***************************************/

/*Creating categories for operationalization*/
proc format;
value age
1="=<45"
2="45-60"
3=">60";
value nodes
1= "=<3"
2="4-9"
3=">=10";
value size
1="=<20 mm"
2="21-30 mm"
3=">30 mm";
value er
1=">=20 fmol/mg"
2="<20 fmol/mg";
value pgr
1=">=20 fmol/mg"
2="<20 fmol/mg";
run;

/*Creating a new dataset with operationalized variables*/
data BREAST_1;
set work.final_breast;
/*Creating age categories*/
if age le 45 then age_cat=1;
else if age gt 45 and age le 60 then age_cat=2;
else if age gt 60 then age_cat=3;

/*Creating nodes categories*/
if nodes le 3 then nodes_cat=1;
else if nodes ge 4 and nodes le 9 then nodes_cat=2;
else if nodes ge 10 then nodes_cat=3;
/*Creating tumor size categories*/
if size le 20 then size_cat=1;
else if size ge 21 and size le 30 then size_cat=2;
else if size gt 30 then size_cat=3;
/*Creating estrogen categories*/
if er ge 20 then er_cat=1;
else if er lt 20  then er_cat=2;

/*Creating progesteron categories*/
if pgr ge 20 then pgr_cat=1;
else if pgr lt 20  then pgr_cat=2;

format age_cat age. nodes_cat nodes. size_cat size. er_cat er. pgr_cat pgr.;
run;

/***************************************
*           Descriptive statistics     *
****************************************/

/*Categorical variables */
/*for the treatment group*/
proc freq data=BREAST_1;
where hormon = 1;
table meno grade age_cat nodes_cat size_cat er_cat pgr_cat;
title "treatment group";
run;
/*for the placebo group*/
proc freq data=BREAST_1;
where hormon = 0;
table meno grade age_cat nodes_cat size_cat er_cat pgr_cat;
title "placebo group";
run;

/*ChiSquare Test assessing the bivariate associations between covariates and hormone therapy */
proc freq data= Breast_1;
table age_cat*hormon /chisq;
run;
