/* mock input table standing in for the cluster-only library */
libname raw '.';

data raw.enrollee65_ndi_0008;
	length icd_code $ 7 record_cond_1-record_cond_8 $ 7;
	input bene_id zip_code bene_enrollmt_ref_yr month enrollee_age bene_sex_ident_cd bene_race_cd bene_death_dt : yymmdd10. ndi_death_dt : yymmdd10. icd_code $ record_cond_1 $ record_cond_2 $;
	format bene_death_dt ndi_death_dt yymmdd10.;
	datalines;
1 10001 2000 3 70 1 1 2000-03-15 2000-03-15 I219 I219 I500
2 10001 2000 5 68 2 2 . . . . .
3 20002 2001 7 81 2 1 2001-07-02 2001-07-02 J449 J449 J180
4 20002 2001 9 75 1 4 2001-10-11 2001-10-11 C349 C349 .
5 30003 2002 1 66 2 5 2002-01-20 2002-01-20 G309 F03 G309
6 30003 2002 4 90 1 6 . . . . .
;
run;

/* ---- from code/data-processors/cms-icd-rc.sas ---- */


* create death dataset with ICD Code;
data raw.enrollee65_dead_ndi_0008_icd; 
	format year BEST12.; 
	set raw.enrollee65_ndi_0008;
	YEAR=BENE_ENROLLMT_REF_YR;
	if ICD_CODE ne '' then output;
	keep BENE_ID BENE_DEATH_DT NDI_DEATH_DT BENE_SEX_IDENT_CD BENE_RACE_CD
		ZIP_CODE YEAR MONTH ENROLLEE_AGE ICD_CODE
		RECORD_COND_1 RECORD_COND_2 RECORD_COND_3 RECORD_COND_4
		RECORD_COND_5 RECORD_COND_6 RECORD_COND_7 RECORD_COND_8;
run;

* create an ID for each beneficiary;
data raw.enrollee65_dead_ndi_0008_icd;
	set raw.enrollee65_dead_ndi_0008_icd;
	bene_code + 1;
run;

data cms;
	set raw.enrollee65_dead_ndi_0008_icd;
	keep ICD_CODE--bene_code;
run;

data cms;
	retain bene_code;
	set cms;
run;

proc export
	data = cms
	outfile='./cms-icd-rc.csv'
	dbms=csv 
	replace;
run;

proc print data=cms(keep=bene_code icd_code); run;
