/*  Time-to-Event Analysis
	RN to BS Online Nursing Program
	created by Valerie Ryan
	last updated July 7, 2020 */

/* Data Manipulation */
*mock data replaces the csv import;
data work.RNBS;
	input id Age_at_Admission Ethnic_Grp_Desc :$10. admit_term_start _2158_OL1 _2158_OL2 _2162_OL1 _2162_OL2 _2165_OL1 _2165_OL2 _2168_OL1 _2168_OL2 _2172_OL1 _2172_OL2 ms_1_end ms_2_end ms_3_end ms_4_end ms_5_end ms_6_end ms_7_end ms_8_end ms_9_end ms_10_end;
	sex='F'; readmit=0; complete_date=.;
	datalines;
1 34 White 21830 1 1 . . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
2 35 Hispanic 21800 1 1 1 1 1 1 1 0 . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
3 44 Hispanic 21800 1 1 1 1 1 1 1 1 . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
4 45 White 21800 1 1 1 1 1 . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
5 45 Hispanic 21830 1 1 1 1 1 1 1 . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
6 33 Black 21830 1 1 0 . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
7 27 Black 21830 1 1 1 1 . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
8 45 White 21830 1 1 1 1 1 1 1 . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
9 45 White 21800 1 0 . . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
10 50 Black 21830 1 1 1 1 1 1 1 1 . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
11 47 White 21830 1 1 1 1 1 1 1 1 . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
12 46 White 21830 1 1 1 1 1 1 1 1 . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
13 24 White 21830 1 1 0 . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
14 46 Black 21800 1 1 1 1 1 1 1 1 1 . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
15 26 White 21830 1 1 1 1 . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
16 41 White 21830 1 1 . . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
17 36 White 21830 1 1 1 1 0 . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
18 39 Black 21830 1 1 1 . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
19 39 White 21800 0 . . . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
20 40 White 21800 1 1 1 1 1 1 1 1 1 1 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
21 41 Black 21830 1 1 1 1 1 . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
22 36 White 21800 1 1 0 . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
23 49 White 21830 1 1 1 1 1 1 . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
24 35 White 21800 1 1 1 . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
25 43 Asian 21800 1 1 1 1 1 1 1 1 1 . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
26 37 White 21800 1 1 1 1 0 . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
27 24 White 21830 1 1 1 0 . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
28 28 Hispanic 21800 1 0 . . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
29 44 White 21800 0 . . . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
30 30 White 21800 1 1 1 1 1 1 . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
31 25 White 21830 1 0 . . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
32 40 White 21800 1 1 1 1 1 1 1 1 1 1 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
33 45 Black 21830 1 1 1 . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
34 25 White 21830 1 0 . . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
35 26 Black 21830 1 1 1 1 1 1 1 1 0 . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
36 32 Hispanic 21800 1 1 1 1 1 1 1 1 0 . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
37 28 White 21800 0 . . . . . . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
38 38 White 21800 1 1 1 1 1 0 . . . . 21856 21912 21968 22024 22080 22136 22192 22248 22304 22360
39 36 White 21830 1 1 1 1 1 . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
40 46 White 21830 1 1 0 . . . . . . . 21886 21942 21998 22054 22110 22166 22222 22278 22334 22390
;
run;
*use proc print to view the data set;
proc print data=RNBS;
run;
*use proc contents to get summary information (e.g. number of variables, number of observations, variable types);
proc contents data=RNBS;
run;
*demographic information: how many people in each race/ethnicity group?;
proc freq data=rnbs;
tables ethnic_grp_desc;
run;
*prep data for analysis: change from wide to long and rename variables;
data long;
	set RNBS;
	mini_semester_pass=_2158_OL1;
	semester=ms_1_end;
	semester_count=1;
	id=id;
	output;
	mini_semester_pass=_2158_OL2;
	semester=ms_2_end;
	semester_count=2;
	id=id;
	output;
	mini_semester_pass=_2162_OL1;
	semester=ms_3_end;
	semester_count=3;
	id=id;
	output;
	mini_semester_pass=_2162_OL2;
	semester=ms_4_end;
	semester_count=4;
	id=id;
	output;
	mini_semester_pass=_2165_OL1;
	semester=ms_5_end;
	semester_count=5;
	id=id;
	output;
	mini_semester_pass=_2165_OL2;
	semester=ms_6_end;
	semester_count=6;
	id=id;
	output;
	mini_semester_pass=_2168_OL1;
	semester=ms_7_end;
	semester_count=7;
	id=id;
	output;
	mini_semester_pass=_2168_OL2;
	semester=ms_8_end;
	semester_count=8;
	id=id;
	output;
	mini_semester_pass=_2172_OL1;
	semester=ms_9_end;
	semester_count=9;
	id=id;
	output;
	mini_semester_pass=_2172_OL2;
	semester=ms_10_end;
	semester_count=10;
	id=id;
	output;
	keep mini_semester_pass semester semester_count id age_at_admission ethnic_grp_desc sex readmit admit_term_start complete_date;
run;
*calculate new variable for time;
data long1;
	set long;
	semester_time = semester - admit_term_start;
	if mini_semester_pass=. then semester_time=.;
run;
*check the new data set;
proc print data=long1;
run;

*create a new variable for zero time;
data marginal;
	set long1;
	zero_time=0;
run;
*check the new data set;
proc print data=marginal;
run;

/* Marginal Models */

*models from time = 0 to current semester;
*event variable is semester count;
*censor variable is mini_semester_pass;

/* Full Marginal Model - Modeling Success */
proc phreg data=marginal covs(aggregate) covm plots(cl overlay=byrow)=(survival cumhaz);
	class Ethnic_Grp_Desc(ref='White');
	model (zero_time semester_time)*mini_semester_pass(1) = Age_at_Admission | Ethnic_Grp_Desc /risklimits ties=efron;
	strata semester_count;
	hazardratio 'interaction' Age_at_Admission /at(Ethnic_Grp_Desc ='White');
	id id;
run;

/* Marginal Model - Modeling Failure */
proc phreg data=marginal covs(aggregate) covm plots(cl overlay=byrow)=(survival cumhaz);
	class Ethnic_Grp_Desc(ref='White');
	model (zero_time semester_time)*mini_semester_pass(0) = Age_at_Admission Ethnic_Grp_Desc /risklimits ties=efron;
	strata semester_count;
	id id;
run;

/* Results */

*only age was statistically significant: 2% less risk of dropping out with each 1 unit increase in age (HR = 0.98);
*race/ethnicity was only statistically significant before grouping race/ethnicity together, unstable estimates;
*race/etnicity not significant after groups combined into one category;


