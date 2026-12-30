*********************************************************;
* Demo: Comparing SAS Compute Server and CAS Server     *;
*       Processing Speeds                               *;
*********************************************************;

/************************************/
/* Compute Server on Base SAS Table */
/************************************/

* Start timer *;
%let _timer_start = %sysfunc(datetime());  

* Set paths *;
%let homedir=%sysget(HOME);
%let path=&homedir/Courses/PGVY;

title "Compute Server PROCS";

libname pvbase "&path/data";

proc contents data=pvbase.bigorders;
run;
title;

proc freq data=pvbase.bigorders;
    tables Country OrderType;
run;

proc means data=pvbase.bigorders;
    var RetailPrice;
    output out=bigorders_sum;
run;

/* Stop timer */
data _null_;
  dur = datetime() - &_timer_start;
  put 30*'-' / ' TOTAL DURATION:' dur time13.2 / 30*'-';
run;



/*************************************/
/* Reset the SAS Session             */
/* Options > Reset SAS session       */
/*************************************/ 



/*************************************/
/* CAS Server with CAS-enabled PROCS */
/*************************************/

* Start timer *;
%let _timer_start = %sysfunc(datetime());  

* Set paths *;
%let homedir=%sysget(HOME);
%let path=&homedir/Courses/PGVY;

cas mySession sessopts=(caslib=casuser timeout=1800);
libname casuser cas caslib = 'casuser';

title "CAS-Enabled PROCS";

caslib pvcas path="&path/data" libref=pvcas;

proc casutil;
   load casdata="bigOrders.sashdat" incaslib="pvcas"
        outcaslib="pvcas" casout="bigOrders" replace; 
   contents casdata="bigOrders" incaslib="pvcas";
quit;
title;

proc freqtab data=pvcas.bigOrders;
    table Country OrderType;
run;

proc mdsummary data=pvcas.bigOrders;
    var RetailPrice;
    output out=pvcas.bigOrders_sum;
run;

/* Stop timer */
data _null_;
  dur = datetime() - &_timer_start;
  put 30*'-' / ' TOTAL DURATION:' dur time13.2 / 30*'-';
run;

cas mySession terminate;
