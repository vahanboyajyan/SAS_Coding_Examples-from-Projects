/* jenner-check bundle autoexec: t006_ile_categorize_freq
   Source: ILE_Final_Publication_SAS Coding (vahanboyajyan/SAS_Coding_Examples-from-Projects)
   The original script builds FINAL.COMBINED_SHORT by unzipping and merging
   several NHANES XPT transport files via hardcoded Windows libnames. We
   substitute a small inline sample with the same columns the diabetes/DMFT
   categorization logic reads, so that logic runs unmodified against
   real-shaped data. */
options obs=100; /* cap input rows for the captured run */

data work.combined_short;
  input SEQN DIQ010 LBXGH RIDAGEYR RIAGENDR RIDRETH3 DMDEDUC2
        SMQ020 SMQ040 BMXBMI OHQ030 INDFMPIR sddsrvyr
        OHX02CTC $ OHX03CTC $ OHX04CTC $ OHX05CTC $;
  datalines;
1001 1 6.8 52 1 3 4 1 2 27.4 2 2.1 66 Z E . .
1002 2 5.2 41 2 1 5 2 . 22.1 1 3.5 66 . . . .
1003 1 7.5 63 1 2 2 1 1 31.0 3 0.8 8  P Z . .
1004 3 5.4 29 2 4 3 2 . 19.8 5 1.2 9  . . . .
1005 2 6.1 47 1 6 1 1 3 24.0 4 0.6 66 F . . .
1006 3 5.0 55 2 3 5 2 . 28.7 6 2.8 8  . . . .
1007 1 8.2 38 1 1 4 1 1 33.5 2 1.0 66 Z Z E .
1008 2 5.6 60 2 2 2 2 . 26.3 3 4.0 9  P . . .
1009 3 4.9 33 1 4 5 2 . 21.9 1 0.4 66 . . . .
1010 1 7.0 70 2 7 3 1 2 29.9 5 1.7 8  Z . . .
1011 2 5.9 45 1 3 4 2 . 23.5 2 2.2 66 . . . .
1012 3 5.3 26 2 1 5 2 . 20.2 1 3.1 9  . . . .
1013 1 6.9 58 1 5 2 1 2 30.5 4 0.9 66 F E . .
1014 2 6.3 49 2 6 1 1 3 25.1 3 1.5 8  . . . .
1015 3 5.1 36 1 2 4 2 . 22.8 6 2.6 9  . . . .
;
run;
