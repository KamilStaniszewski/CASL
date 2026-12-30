*********************************************************;
* Activity 4.01                                         *;
* NOTE: If you have not setup the Autoexec file in      *;
*       SAS Studio, open and submit startup.sas first.  *;
*********************************************************;

proc cas;
	table.columnInfo /table={name="heart" ,caslib="casuser"};
run;















*****************************;
* SOLUTION                  *;
*****************************;
/*
proc cas;
   table.columnInfo /
      table={caslib="casuser",name="heart"};
run;
*/