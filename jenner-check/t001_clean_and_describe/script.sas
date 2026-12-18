/* Sample rows standing in for vehicles.csv (the full Craigslist extract is not in the repo) */
libname project '.';
title;

data project.UsedCarsProject;
	length paint_color fuel transmission type condition cylinders title_status state $12 url region_url image_url $20;
	input price odometer year paint_color $ fuel $ transmission $ type $ condition $ cylinders $ title_status $ state $;
	url='http://x'; region_url='http://r'; image_url='http://i'; lat=32.5; long=-96.7; id=_n_; vin='V'; description='d'; county=.; size='';
	datalines;
21973 9919 2012 black diesel manual SUV excellent 6 salvage ca
15213 17838 2005 silver hybrid automatic truck fair 8 clean ny
24653 25757 2016 grey gas manual wagon good 4 salvage fl
17893 33676 2009 blue diesel automatic sports excellent . clean tx
0 41595 2002 red hybrid manual hybrid fair 8 salvage ca
20573 49514 2013 white gas automatic sedan good 4 clean ny
10213 57433 2006 black diesel manual SUV excellent 6 salvage fl
23254 65352 2017 silver hybrid automatic truck fair . clean tx
12894 450000 2010 grey gas manual wagon good 4 salvage ca
6134 81190 2003 blue diesel automatic sports excellent 6 clean ny
19174 89109 2014 . hybrid manual hybrid fair 8 salvage fl
8814 97028 2007 white gas automatic sedan good . clean tx
21854 104947 2018 black diesel manual SUV excellent 6 salvage ca
11494 112866 2011 silver hybrid automatic truck fair 8 clean ny
4734 120785 2004 grey gas manual wagon good 4 salvage fl
14174 128704 2015 blue diesel automatic sports excellent . clean tx
7414 136623 2008 red hybrid manual hybrid fair 8 salvage ca
16854 144542 2019 white gas automatic sedan good 4 clean ny
22594 2461 2012 black diesel manual SUV excellent 6 salvage fl
15835 10380 2005 silver hybrid automatic truck fair . clean tx
25275 18299 2016 grey gas manual wagon good 4 salvage ca
18515 26218 2009 . diesel automatic sports excellent 6 clean ny
8155 34137 2002 red hybrid manual hybrid fair 8 salvage fl
21195 42056 2013 white gas automatic sedan good . clean tx
10835 49975 2006 black diesel manual SUV excellent 6 salvage ca
23875 57894 2017 silver hybrid automatic truck fair 8 clean ny
13515 65813 2010 grey gas manual wagon good 4 salvage fl
6755 73732 2003 blue diesel automatic sports excellent . clean tx
19795 81651 2014 red hybrid manual hybrid fair 8 salvage ca
9435 89570 2007 white gas automatic sedan good 4 clean ny
22475 97489 2018 black diesel manual SUV excellent 6 salvage fl
12116 105408 2011 silver hybrid automatic truck fair . clean tx
5356 113327 2004 . gas manual wagon good 4 salvage ca
14796 121246 2015 blue diesel automatic sports excellent 6 clean ny
8036 129165 2008 red hybrid manual hybrid fair 8 salvage fl
17476 137084 2019 white gas automatic sedan good . clean tx
10716 145003 2012 black diesel manual SUV excellent 6 salvage ca
16456 2922 2005 silver hybrid automatic truck fair 8 clean ny
25896 10841 2016 grey gas manual wagon good 4 salvage fl
19136 18760 2009 blue diesel automatic sports excellent . clean tx
;
run;

	* Check the price and odometer columns;

proc means data=project.UsedCarsProject
	maxdec=2 fw=10 printalltypes
	n mean median std q1 q3 QRANGE min max;
	VAR price odometer;
	title 'Statistics for Numeric columns';
RUN;
	* Drop the columns with all unique values in each record and most of missing records;
data project.UsedCarsProject1;
	set project.UsedCarsProject
	(drop =  url: region_url: image_url lat long vin id description county size );  /* ":" is the wild character */
run;

	* Checking the count of missing values;
proc format;
 value $missfmt ' '='Missing' other='Not Missing';
 value  missfmt  . ='Missing' other='Not Missing';
run;

proc freq data=project.UsedCarsProject1; 
	format _CHAR_ $missfmt.; /* apply format for the duration of this PROC */
	tables _CHAR_ / missing missprint nocum nopercent;
	format _NUMERIC_ missfmt.;
	tables _NUMERIC_ / missing missprint nocum nopercent;
	title 'Count Missing values for all variables';
run;

	* Delete extreme observations and create a log price variable; 
data project.UsedCarsProject2;
	set project.UsedCarsProject1(where=(price between 1 and 50000));
run;

data project.UsedCarsProject3;
	set project.UsedCarsProject2(where=(odometer between 0 and 400000));
	logPrice = log(price);
run;

data project.UsedCarsProject4;
	set project.UsedCarsProject3;
	Age=2020 - Year;
run;

proc means data=project.UsedCarsProject4 n mean median max min ;
	class paint_color;
	var price;
	title 'price stats as per the car color';
run;
data project.UsedCarsProject5;
	set project.UsedCarsProject4(where=(age between 0 and 35));
	logAge = log(Age);
run;
