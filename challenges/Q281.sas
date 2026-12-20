/* Q281   6 kyu   Market weeks · Raw readings
   Raw readings in market weeks

   Return the weekday number of an ISO date with Sunday numbered 1 and Saturday numbered 7. Return id and the
   result as value for every record.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Derek Morgan (2015)
   Demystifying Date and Time Intervals
   PDF page 2   https://support.sas.com/resources/papers/proceedings15/2460-2015.pdf#page=2
   Compute the value at the original row level before changing the shape of the table.
   Which input is most likely to expose a boundary error? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-01
2 A 2024-01-06
3 A 2024-01-04
4 A 2024-01-13
5 B 2024-01-02
6 B 2024-01-03
7 B 2024-01-07
8 B 2024-01-05
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 2
   2 | 7
   3 | 5
   4 | 7
   5 | 3
   6 | 4
   7 | 1
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=2024-01-01. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
