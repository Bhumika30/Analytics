/* Sample rows standing in for the cleaned UsedCarsProject5 table (vehicles.csv is not in the repo) */
libname project '.';
title;

data project.UsedCarsProject5;
	input price odometer Age;
	datalines;
21973 9919 8
15213 17838 15
24653 25757 4
17893 33676 11
20573 49514 7
10213 57433 14
23254 65352 3
6134 81190 17
19174 89109 6
8814 97028 13
21854 104947 2
11494 112866 9
4734 120785 16
14174 128704 5
7414 136623 12
16854 144542 1
22594 2461 8
15835 10380 15
25275 18299 4
18515 26218 11
8155 34137 18
21195 42056 7
10835 49975 14
23875 57894 3
13515 65813 10
6755 73732 17
19795 81651 6
9435 89570 13
22475 97489 2
12116 105408 9
5356 113327 16
14796 121246 5
8036 129165 12
17476 137084 1
10716 145003 8
16456 2922 15
25896 10841 4
19136 18760 11
;
run;

*Regression: price v/s Odometer;

ods graphics on;
proc reg data=project.UsedCarsProject5;
	model price = odometer;
	title "Reg1: Model with price and odometer";
	run;
quit;  

	* Use 4th-degree polynomial as the highest-degree model;

proc glmselect data=project.UsedCarsProject5 outdesign=d_usedCars;
	effect p_odometer=polynomial(odometer / degree = 4);
	FourDegrees_GLM: model price = p_odometer / selection = none;
	title "Quadratic Polynomial using UsedCars Dataset";
run;

proc reg data=d_usedCars plots (unpack) = (diagnostics (stats=none));
	Cubic_Model: model price = &_GLSMOD / lackfit;
	title "Diagnostic plots: UsedCars Data";
run;

%let interval=Age odometer;

ods graphics on;
proc reg data=project.UsedCarsProject5;
	continous: model price = &interval;
	title "Price Model - Generate Diagnostic Plots";
run;
quit;

proc reg data=project.UsedCarsProject5;
   wSCORE: model price = &interval / vif;
   title 'Collinearity Diagnostics';
run;
quit;
