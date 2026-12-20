/* Q494   3 kyu   Member milestones · Sliding totals
   Sliding totals in member milestones

   Count completed full years as of today_iso. Both dates are ISO strings. Call this result value. Return id
   and rolling, the sum of this value and at most two immediately preceding values in the crew. Use the
   rows available at the start. Use increasing id order within each crew.

   Write work.sl_result with id, rolling.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Mark Keintz (2013)
   Arrays Plus Data Step Plus Cramer's Rule = Fast Rolling Regressions
   PDF page 6   https://saslexicon.org/NESUG/2013/117_Final_Paper.pdf#page=6
   Three retained slots are sufficient. Overwrite the oldest slot and clear the whole buffer at each new
   group.
   Which value leaves the window when the fourth row arrives? */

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
