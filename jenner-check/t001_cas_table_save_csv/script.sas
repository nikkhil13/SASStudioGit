cas casauto;
caslib _all_ assign;

/* sample rows standing in for the PUBLIC.CLAIMS_DETAILS table on the Viya server */
data work.claims_src;
  input claim_id $ claim_type $ amount;
  datalines;
C001 medical 120.50
C002 dental 80.00
C003 medical 410.25
C004 vision 55.00
C005 dental 199.99
;
run;

proc casutil;
  load data=work.claims_src outcaslib="PUBLIC" casout="CLAIMS_DETAILS";
quit;

proc cas;
  
   table.save result=r /                                          /* 2*/
      name="disk_table.csv" /* name of the table to be created on disk, it will save in CSV format*/
      replace=TRUE
      table={name="CLAIMS_DETAILS" caslib="PUBLIC"};  /* 'name' is in-memory table name and caslib is the name of the input caslib */
run;
