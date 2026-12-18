/* Sample rows standing in for the cleaned UsedCarsProject5 table (vehicles.csv is not in the repo) */
libname project '.';
title;

data project.UsedCarsProject5;
	length paint_color fuel type $12;
	input price odometer year paint_color $ fuel $ type $;
	Age=2020 - Year;
	logPrice = log(price);
	logAge = log(Age);
	datalines;
21973 9919 2012 black diesel SUV
15213 17838 2005 silver hybrid truck
24653 25757 2016 grey gas wagon
17893 33676 2009 blue diesel sports
20573 49514 2013 white gas sedan
10213 57433 2006 black diesel SUV
23254 65352 2017 silver hybrid truck
6134 81190 2003 blue diesel sports
19174 89109 2014 unknown hybrid hybrid
8814 97028 2007 white gas sedan
21854 104947 2018 black diesel SUV
11494 112866 2011 silver hybrid truck
4734 120785 2004 grey gas wagon
14174 128704 2015 blue diesel sports
7414 136623 2008 red hybrid hybrid
16854 144542 2019 white gas sedan
22594 2461 2012 black diesel SUV
15835 10380 2005 silver hybrid truck
25275 18299 2016 grey gas wagon
18515 26218 2009 unknown diesel sports
8155 34137 2002 red hybrid hybrid
21195 42056 2013 white gas sedan
10835 49975 2006 black diesel SUV
23875 57894 2017 silver hybrid truck
13515 65813 2010 grey gas wagon
6755 73732 2003 blue diesel sports
19795 81651 2014 red hybrid hybrid
9435 89570 2007 white gas sedan
22475 97489 2018 black diesel SUV
12116 105408 2011 silver hybrid truck
5356 113327 2004 unknown gas wagon
14796 121246 2015 blue diesel sports
8036 129165 2008 red hybrid hybrid
17476 137084 2019 white gas sedan
10716 145003 2012 black diesel SUV
16456 2922 2005 silver hybrid truck
25896 10841 2016 grey gas wagon
19136 18760 2009 blue diesel sports
;
run;

ods graphics / imagemap=on;

proc univariate data=project.UsedCarsProject5 normal noprint;
	var price logPrice odometer;
	histogram price logPrice odometer / normal kernel;
	inset n mean std / position = ne;
	probplot logPrice;
	title "Distribution Analysis - Continous Variables";
run;

   proc chart data=project.UsedCarsProject5;
   hbar paint_color;
   title 'Frequency distribution for paint_color of the car';
run;

proc freq data=project.UsedCarsProject5;
	tables fuel  / plots= freqplot(twoway=stacked orient=horizontal);
	title "Frequency Analysis - Fuel";
run;
proc freq data=project.UsedCarsProject5;
	tables paint_color  / plots= freqplot(twoway=stacked orient=horizontal);
	title "Frequency Analysis - Color";
run;
