/* mock input table standing in for the cluster-only library */
libname raw '.';

data raw.enrollee65_ndi_0008;
	length icd_code record_cond_1-record_cond_8 $ 7;
	input bene_id zip_code bene_enrollmt_ref_yr month enrollee_age bene_sex_ident_cd bene_race_cd bene_death_dt : yymmdd10. icd_code $ record_cond_1 $ record_cond_2 $;
	format bene_death_dt yymmdd10.;
	datalines;
1 10001 2000 3 70 1 1 2000-03-15 I219 I219 I500
2 10001 2000 5 68 2 2 . . . .
3 20002 2001 7 81 2 1 2001-07-02 J449 J449 J180
4 20002 2001 9 75 0 4 2001-10-11 C349 C349 .
5 30003 2002 1 66 2 5 2002-01-20 G309 F03 G309
6 30003 2002 4 90 0 6 . . . .
;
run;

/* ---- from code/data-processors/cmstotal.sas ---- */


/*****************************/
* Total enrollee;
proc sql;
	title 'Total CMS enrollee 2000-2008';
	select count(distinct bene_id) as num_enrollee
	from raw.enrollee65_ndi_0008;
quit;


/*****************************/
* Total zipcode;
proc sql;
	title 'Total zipcodes with CMS enrollee 2000-2008';
	select count(distinct zip_code) as num_zipcode
	from raw.enrollee65_ndi_0008;
quit;

/*****************************/
* Total Unidentified sex;
proc sql;
	title 'Total unidentified sex CMS enrollee 2000-2008';
	select count(distinct zip_code) as num_zipcode
	from raw.enrollee65_ndi_0008
	where bene_sex_ident_cd = 0;
quit;
