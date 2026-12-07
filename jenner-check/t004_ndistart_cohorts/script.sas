/* mock input table standing in for the cluster-only library */
libname cms '.';
libname prcs1 '.';
libname prcs2 '.';

data cms.enrollee65_ndi_0008_clean;
	length sex $1;
	input bene_id year month sex $ pm_1yr no2_1yr o3max8h_warm ses_zip X_bmi_mean;
	datalines;
1 2000 1 M 12.1 15.2 40.1 0.5 27.1
1 2000 2 M 12.3 15.0 41.0 0.5 27.1
2 2000 1 F 9.8 . 38.2 -0.2 .
2 2001 1 F 9.9 11.0 39.0 -0.2 24.3
3 2001 5 U 8.4 10.1 35.0 1.1 26.0
4 2002 3 F . 12.0 36.0 0.3 25.0
4 2002 4 F 7.7 12.5 . 0.3 25.0
5 2003 6 M 10.0 14.1 42.2 . 28.8
;
run;

/* ---- from code/data-processors/ndistart.sas ---- */
/** Done;*/
/*proc sort data=cms.enrollee65_ndi_0008_clean;*/
/*	by bene_id year month; */
/*run;*/


/* beneficiries at time of enrollment */

* with pm data;
data master0;
	set cms.enrollee65_ndi_0008_clean;
	where sex ne 'U' and pm_1yr ne . and ses_zip ne .;
run;

proc sort data=master0 nodupkey out=prcs1.enrollee_pm_start;
	by bene_id; 
run;


* with no2 data;
data master0;
	set cms.enrollee65_ndi_0008_clean;
	where sex ne 'U' and pm_1yr ne . and no2_1yr ne . and ses_zip ne .;
run;

proc sort data=master0 nodupkey out=prcs1.enrollee_no2_start;
	by bene_id; 
run;

* with o3 data;
data master0;
	set cms.enrollee65_ndi_0008_clean;
	where sex ne 'U' and pm_1yr ne . and o3max8h_warm ne . and ses_zip ne .;
run;

proc sort data=master0 nodupkey out=prcs2.enrollee_o3_start;
	by bene_id; 
run;

* with pm and brfss data;
data master0;
	set cms.enrollee65_ndi_0008_clean;
	where sex ne 'U' and pm_1yr ne . and ses_zip ne . and X_bmi_mean ne .;
run;
	
proc sort data=master0 nodupkey out=prcs1.enrollee_pm_brfss_start;
	by bene_id; 
run;

* with no2 and brfss data;
data master0;
	set cms.enrollee65_ndi_0008_clean;
	where sex ne 'U' and pm_1yr ne . and no2_1yr ne . and ses_zip ne . and X_bmi_mean ne .;
run;
	
proc sort data=master0 nodupkey out=prcs1.enrollee_no2_brfss_start;
	by bene_id; 
run;

* with o3 and brfss data;
data master0;
	set cms.enrollee65_ndi_0008_clean;
	where sex ne 'U' and pm_1yr ne . and o3max8h_warm ne . and ses_zip ne . and X_bmi_mean ne .;
run;
	
proc sort data=master0 nodupkey out=prcs2.enrollee_o3_brfss_start;
	by bene_id; 
run;

/* quick look at two of the cohorts */
proc print data=prcs1.enrollee_pm_start; run;
proc print data=prcs2.enrollee_o3_brfss_start; run;
