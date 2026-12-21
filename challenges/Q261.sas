/* Q261   6 kyu   One day shy of a medal
   Row calculation · member milestones

   A sailing club awards pins on membership anniversaries. Someone who joined in December insists
   that January makes a full year.

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Derek Morgan (2015)
   Demystifying Date and Time Intervals
   PDF page 3   https://support.sas.com/resources/papers/proceedings15/2460-2015.pdf#page=3
   Compare a calendar boundary with an interval measured from the original start date. Try the day
   just before an anniversary.
   Which method measures complete years from the actual joining date? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2019-08-01 2023-08-01
2 A 2020-03-01 2024-03-15
3 A 2018-06-04 2024-06-04
4 A 2016-12-12 2024-12-12
5 B 2024-01-01 2025-01-01
6 B 2023-12-31 2024-01-01
7 B 2015-03-10 2024-03-09
8 B 2017-05-04 2023-05-04
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 4
   3 | 6
   4 | 8
   5 | 1
   6 | 0
   7 | 8
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   joined=2019-08-01, today_iso=2023-08-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
