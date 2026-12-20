/* Q492   6 kyu   Member milestones · Running line
   Running line in member milestones

   Count completed full years as of today_iso. Both dates are ISO strings. Call this result value. Return id
   and the cumulative sum as balance through that record. Start a new total in each crew. Use increasing
   id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2024-01-01 2025-01-01
2 A 2023-12-31 2024-01-01
3 A 2015-03-10 2024-03-09
4 A 2016-12-12 2024-12-12
5 B 2020-03-01 2024-03-15
6 B 2017-05-04 2023-05-04
7 B 2019-08-01 2023-08-01
8 B 2018-06-04 2024-06-04
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 1
   3 | 9
   4 | 17
   5 | 4
   6 | 10
   7 | 14
   8 | 20
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2020-03-01, today_iso=2024-03-15. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 20) */
