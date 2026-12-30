/* This will not run in Viya for Learners without modifications */
/* To run this on the virtual lab execute startup.sas first */

* Store the path of the PGVY course folder *;
%let homedir=%sysget(HOME);
%let path=&homedir/Courses/PGVY;

* Create traditional SAS library reference to the course PGVY/data folder *;
libname pvbase "&path/data";

/* Create the bigOrders SAS data set */
%macro createBigOrders(copies=5);

data pvbase.bigOrders;
	set 
        %do i=1 %to &copies;
            pvbase.orders 
        %end;
    ;
run;
%mend createBigOrders;

%createBigOrders




/* Create the bigOrders.sashdat file */

cas mySession sessopts=(caslib=casuser timeout=1800);

* Create a libref to a Caslib *;
caslib pvcas path="&path/data";

/* Load pvbase.bigorders to CAS */
proc casutil;
    load casdata="bigorders.sas7bdat" incaslib="pvcas"
         casout="bigOrders" outcaslib="pvcas" 
         replace;
quit;

/* Save the bigorders CAS table as a sashdat file */
proc casutil;
    save casdata="bigOrders" incaslib="pvcas" 
         casout="bigOrders" outcaslib="pvcas"
	     replace;

	droptable casdata="bigOrders" incaslib="pvcas" quiet;
quit;


cas mySession terminate;
libname pvbase clear;