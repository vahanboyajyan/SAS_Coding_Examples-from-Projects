/* jenner-check bundle: t006_ile_categorize_freq
   Adapted from "ILE_Final_Publication_SAS Coding", lines ~230-403
   (vahanboyajyan/SAS_Coding_Examples-from-Projects).
   Changes from upstream: FINAL.COMBINED_SHORT -> work.combined_short (see
   autoexec.sas); the tooth-decay array is trimmed from the original's 28
   OHXnnCTC variables to the 4 we mock (OHX02CTC-OHX05CTC) since the rest of
   the DMFT logic, weighting, and diabetes-status derivation are unmodified. */

/******************************************************************
*                  VARIABLE OPERATIONALIZATION                    *
*******************************************************************/
/*Formatting the new variables into categories*/
proc format;
value DIAB_STATUS
1= "Diabetes"
2= "Prediabetes"
3= "No diabates";
value DMFT_CAT
1= "High Caries Exp"
0= "Low Caries Exp";
value SEX
1="Male"
2="Female";
value SMOKING_STATUS
1= "Current smoker"
2= "Former smoker"
3= "Never smoker";
run;

data work.combined_short2;
set work.combined_short;

/*Creating a variable for Diabetes Status */
if DIQ010 in (7 9 .) and LBXGH = . then DIAB_STATUS=.;
else if DIQ010 = 1 or LBXGH ge 6.5  then DIAB_STATUS = 1;
else if DIQ010 = 3 or LBXGH ge 5.7 and LBXGH le 6.4  then DIAB_STATUS = 2;
else if DIQ010 = 2 or LBXGH lt 5.7 then DIAB_STATUS = 3;

/* Initialize counter for DMFT */
DMFT = 0;
/* Initialize missing count */
missing_count = 0;
/* Loop through the tooth variables for each tooth (trimmed sample: 4 of the original 28) */
array tooth_vars{4} $ OHX02CTC OHX03CTC OHX04CTC OHX05CTC;

do i = 1 to 4;
  /* Check if the tooth is decayed, missing, or filled */
  if tooth_vars{i} in ('Z', 'E', 'F', 'P', 'R') then DMFT + 1;
  /* Check if the value is missing */
  if missing(tooth_vars{i}) then missing_count + 1;
end;
/* Check if more than 2 of the 4 mocked variables are missing, then set DMFT to missing */
if missing_count > 2 then DMFT = .;

/*Creating a categorical variable for DMFT*/
if DMFT = . then DMFT_CAT = .;
else if DMFT ge 2 then DMFT_CAT=1;
else DMFT_CAT=0;

/*Creating a new variable for Gender*/
if RIAGENDR = . then SEX = .;
else if RIAGENDR = 1 then SEX=1;
else SEX=2;

/*Creating a variable for Smoking status*/
if SMQ020 in (7 9) then SMOKING_STATUS=.;
else if SMQ020=1 and SMQ040=1 then SMOKING_STATUS=1;
else if SMQ020=1 and SMQ040=2 then SMOKING_STATUS=1;
else if SMQ020=1 and SMQ040=3 then SMOKING_STATUS=2;
else if SMQ020=2 then SMOKING_STATUS=3;

format DIAB_STATUS DIAB_STATUS. SEX SEX. SMOKING_STATUS SMOKING_STATUS. DMFT_CAT DMFT_CAT.;
run;

/*Frequencies and means for newly created outcome and exposure variables*/
proc freq data=work.combined_short2;
table DIAB_STATUS DMFT_CAT;
run;

/*Frequencies of other covariates*/
proc freq data=work.combined_short2;
table SEX SMOKING_STATUS;
run;
