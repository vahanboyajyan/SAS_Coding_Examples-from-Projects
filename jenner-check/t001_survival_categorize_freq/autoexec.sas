/* jenner-check bundle autoexec: t001_survival_categorize_freq
   Source: Survival Analysis_Final_Project.sas (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   The original script reads FINAL.BREAST via a libname pointed at the author's local
   Windows path. We substitute a small inline sample with the same columns
   (age, meno, size, grade, nodes, er, pgr, hormon, rfstime, status) so the
   categorization + PROC FREQ logic runs unmodified against real-shaped data. */
options obs=100; /* cap input rows for the captured run */

data work.breast;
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

/* Categorize into FINAL for the excerpted script below (renamed BREAST_1 upstream) */
data work.final_breast;
  set work.breast;
run;
