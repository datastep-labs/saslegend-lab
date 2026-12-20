/* Q19   7 kyu   Dispatch list
   Subsetting and PROC PRINT

   Keep urgent unshipped parcels only. Create the result table and print id and city with column labels and no row numbers.

   Use work.sl_shipments. Create the following output.
   work.sl_result   id, city
   Choose Test or Attempt in SASLegend. */

/* Read first   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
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
DATA work.sl_result;
  SET work.sl_shipments;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND city = 'Oslo') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND city = 'Lima') */
