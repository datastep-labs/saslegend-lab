/* Q1046   8 kyu   The parcel counter
   A single total with OUTPUT OUT=

   The warehouse has received a single invoice for a day of van trips. Before signing, the foreman
   wants a fleet count he can reconcile with the delivery slips.

   Use PROC SUMMARY to add the cartons in work.sl_vans across the entire fleet. Each row represents
   one trip.
   Return exactly one observation with trips and cartons_total. A trip carrying zero cartons still
   counts.

   Output work.sl_result   trips (number), cartons_total (number) */

/* Read first   Christianna S. Williams (2015)
   PROC SQL for PROC SUMMARY Stalwarts
   PDF page 3   https://support.sas.com/resources/papers/proceedings15/3154-2015.pdf#page=3
   Find _FREQ_ in the procedure output. Decide which count describes input records before you
   consider the values of any one measurement.
   Is a trip with no cartons still an input observation? */

/* Prepared inputs */
DATA work.sl_vans;
  INPUT van :$1. cartons;
  DATALINES;
A 7
B 0
A 3
C 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   trips | cartons_total
   4 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many trips did the fleet make?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the result has a
   single row and no automatic grouping columns.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (trips num, cartons_total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=trips = 4 AND cartons_total = 12) */
