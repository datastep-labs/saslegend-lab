/* Q1129   5 kyu   Three docks in sequence
   Filling arrays from consecutive observations

   The port authority samples the first three recorded loads in each harbor. A ship that sails past
   the scale should leave room for the next arrival.

   The arrivals in work.sl_docks are grouped by harbor and already in arrival order. Use an array to
   store the first three known loads for each harbor. Zero is a known load.
   Return harbor, load1, load2 and load3. Pack values to the left, leave unused slots missing and
   ignore later loads.

   Output work.sl_result   harbor (text), load1 (number), load2 (number), load3 (number) */

/* Read first   Mike Zdeb (2012)
   Long-to-Wide: PROC TRANSPOSE vs Arrays vs PROC SUMMARY
   PDF page 6   https://saslexicon.org/NESUG/2012/ff01.pdf#page=6
   Look at how successive deposits fill the array from left to right when a month number is
   unavailable.
   When should the destination position advance if one load is missing? */

/* Prepared inputs */
DATA work.sl_docks;
  INPUT harbor :$1. load;
  DATALINES;
A 8
A .
A 2
A 0
A 6
B .
B 7
C .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   harbor | load1 | load2 | load3
   A | 8 | 2 | 0
   B | 7 | . | .
   C | . | . | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What goes into slot 3 for harbor A?
   Pause after a read. Check that harbor C still appears without inheriting any values
   from B.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (harbor CHAR(1), load1 num, load2 num, load3 num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=harbor = 'A' AND load1 = 8 AND load2 = 2 AND load3 = 0) */
/* @assert row_count(work.sl_result, equals=1, where=harbor = 'B' AND load1 = 7 AND load2 = . AND load3 = .) */
/* @assert row_count(work.sl_result, equals=1, where=harbor = 'C' AND load1 = . AND load2 = . AND load3 = .) */
