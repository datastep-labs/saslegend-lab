/* Q319   4 kyu   Ticket booth · Sliding totals
   Sliding totals in ticket booth

   Calculate the price of all seats after one voucher per purchase. Never charge less than zero. Call this
   result value. Return id and rolling, the sum of this value and at most two immediately preceding values
   in the crew. Use the rows available at the start. Use increasing id order within each crew.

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
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 1 5 7
2 A 1 9 3
3 A 4 2 4
4 A 2 4 0
5 B 2 5 1
6 B 2 4 2
7 B 2 3 2
8 B 3 3 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 0
   2 | 6
   3 | 10
   4 | 18
   5 | 9
   6 | 15
   7 | 19
   8 | 18
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=2,
   price=5, voucher=1. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 19) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 18) */
