/* Q251   7 kyu   Calendar nights · Raw readings
   Raw readings in calendar nights

   Calculate nights between arrival and departure using ISO dates. A same-day stay has zero nights. Return id
   and the result as value for every record.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Derek Morgan (2015)
   Demystifying Date and Time Intervals
   PDF page 2   https://support.sas.com/resources/papers/proceedings15/2460-2015.pdf#page=2
   Compute the value at the original row level before changing the shape of the table.
   Which input is most likely to expose a boundary error? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-02-26 2024-03-03
2 A 2024-01-31 2024-02-01
3 A 2024-04-04 2024-04-10
4 A 2024-02-29 2024-02-29
5 B 2024-12-29 2025-01-02
6 B 2025-02-21 2025-03-01
7 B 2024-01-30 2024-02-07
8 B 2024-06-11 2024-06-15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 1
   3 | 6
   4 | 0
   5 | 4
   6 | 8
   7 | 8
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   arrive=2024-02-26, leave=2024-03-03. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
