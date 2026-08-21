/* jenner-check bundle autoexec: t003_survival_phreg_cox
   Source: Survival Analysis_Final_Project.sas (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   Substitutes the FINAL.BREAST libname read (hardcoded Windows path in the original)
   with an inline sample, then reproduces the script's own categorization step
   so PROC PHREG runs against BREAST_1 exactly as the author built it. */
options obs=100; /* cap input rows for the captured run */

data work.final_breast;
  input age meno size grade nodes er pgr hormon rfstime status;
  datalines;
38 0 18 2 0  75 120 0 1200 1
52 1 25 3 4  10  15 1  800 1
61 1 30 3 9   5   8 0  450 1
45 0 15 1 0 110 210 1 1600 0
58 1 22 2 3  30  40 0 1000 1
33 0 40 3 12  8  12 1  300 1
70 1 12 1 0 200 150 0 1900 0
47 0 28 2 6  20  25 1  700 1
55 1 35 3 15  4   6 0  200 1
41 0 19 1 1  90 100 1 1500 0
63 1 27 2 5  18  22 0  950 1
36 0 33 3 10 12  14 1  400 1
49 0 21 2 2  60  80 0 1300 1
59 1 16 1 0 130 175 1 1750 0
44 0 24 2 4  25  30 1  850 1
;
run;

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

data BREAST_1;
set work.final_breast;
if age le 45 then age_cat=1;
else if age gt 45 and age le 60 then age_cat=2;
else if age gt 60 then age_cat=3;

if nodes le 3 then nodes_cat=1;
else if nodes ge 4 and nodes le 9 then nodes_cat=2;
else if nodes ge 10 then nodes_cat=3;

if size le 20 then size_cat=1;
else if size ge 21 and size le 30 then size_cat=2;
else if size gt 30 then size_cat=3;

if er ge 20 then er_cat=1;
else if er lt 20  then er_cat=2;

if pgr ge 20 then pgr_cat=1;
else if pgr lt 20  then pgr_cat=2;

format age_cat age. nodes_cat nodes. size_cat size. er_cat er. pgr_cat pgr.;
run;
