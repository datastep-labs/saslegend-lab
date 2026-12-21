/* Q19   7 kyu   Dispatch list
   Subsetting and PROC PRINT

   The last courier is pulling up outside. The driver needs a clean list of urgent parcels that are
   still in the building.

   Keep parcels where urgent is 1 and state is anything except Sent. Save id and city.
   Print those columns with the labels Parcel and Destination and no observation numbers. Check the
   printed layout in SAS Output.

   Output work.sl_result   id (number), city (text) */

/* Read first   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
   Separate the condition that selects a row from the way SAS locates it. The same condition must
   work even without an index.
   Which observations qualify, independent of how SAS finds them? */

/* Prepared inputs */
DATA work.sl_shipments;
  INPUT id city :$8. urgent state :$8.;
  DATALINES;
1 Oslo 1 Held
2 Paris 0 Ready
3 Rome 1 Sent
4 Lima 1 Ready
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | city
   1 | Oslo
   4 | Lima
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_shipments?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   city, urgent as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id city);
  SET work.sl_shipments;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND city = 'Oslo') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND city = 'Lima') */
