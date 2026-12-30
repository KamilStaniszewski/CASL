/* This program loads the bigOrders.sashdat file   
     into memory in the Casuser caslib. */

* Set paths *;
%let homedir=%sysget(HOME);
%let path=&homedir/Courses/PGVY;

caslib pvcas path="&path/data";

title "CAS-Enabled PROCS";

proc casutil;
   load casdata="bigOrders.sashdat" incaslib="pvcas"
        outcaslib="casuser" casout="bigOrders" replace; 
quit;
title;