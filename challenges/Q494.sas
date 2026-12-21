/* Q494   3 kyu   Three hands on deck
   Three-row moving windows · member milestones

   The watch rotates one place at a time. Find the combined membership years of the latest three
   sailors to report to each boat.

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
   Read each crew in increasing id order. Return id and rolling, the sum of the current value and up
   to two previous values in that crew.
   Use the available rows at the start. Never borrow a row from the previous crew.

   Output work.sl_result   id (number), rolling (number) */

/* Related reading   Mark Keintz (2013)
   Arrays Plus Data Step Plus Cramer's Rule = Fast Rolling Regressions
   PDF page 5   https://saslexicon.org/NESUG/2013/117_Final_Paper.pdf#page=5
   Look at the state carried between rolling calculations. Use a short window here so you can mark
   exactly which row leaves as a new one enters.
   Watch what enters and leaves the paper’s moving window. What would change with only three
   positions? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2017-05-04 2023-05-04
2 A 2015-03-10 2024-03-09
3 A 2023-12-31 2024-01-01
4 A 2018-06-04 2024-06-04
5 B 2024-01-01 2025-01-01
6 B 2019-08-01 2023-08-01
7 B 2020-03-01 2024-03-15
8 B 2016-12-12 2024-12-12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 6
   2 | 14
   3 | 14
   4 | 14
   5 | 1
   6 | 5
   7 | 9
   8 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2024-01-01, today_iso=2025-01-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, rolling num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 16) */
