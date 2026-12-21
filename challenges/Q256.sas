/* Q256   6 kyu   Midnight on the last day
   Row calculation · billing boundaries

   A studio bills a storage fee every time the calendar rolls into a new month. A box left overnight
   can cost more than one kept for three weeks.

   Set value to the number of first-of-month boundaries crossed between the ISO dates opened and
   closed. A full month need not have elapsed.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Derek Morgan (2015)
   Demystifying Date and Time Intervals
   PDF page 2   https://support.sas.com/resources/papers/proceedings15/2460-2015.pdf#page=2
   Sketch the interval boundaries between the two dates. A short elapsed time can still cross a
   calendar boundary.
   Can a short interval cross a month boundary without lasting a full month? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. opened :$32. closed :$32.;
  DATALINES;
1 A 2024-02-29 2024-08-01
2 A 2024-01-07 2024-01-31
3 A 2024-12-31 2025-04-01
4 A 2024-01-31 2024-09-01
5 B 2024-03-02 2024-07-14
6 B 2023-10-25 2024-04-01
7 B 2024-01-11 2024-09-30
8 B 2024-02-28 2024-03-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 0
   3 | 4
   4 | 8
   5 | 4
   6 | 6
   7 | 8
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   opened=2024-02-29, closed=2024-08-01. Step through the calculation and compare with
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
