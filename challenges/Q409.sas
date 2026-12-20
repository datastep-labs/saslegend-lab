/* Q409   3 kyu   Crate tariffs · Sliding totals
   Sliding totals in crate tariffs

   The first five kilos cost one credit each. Each additional kilo costs three credits. Compute the total.
   Call this result value. Return id and rolling, the sum of this value and at most two immediately
   preceding values in the crew. Use the rows available at the start. Use increasing id order within each
   crew.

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
  INPUT id crew :$2. kg;
  DATALINES;
1 A 5
2 A 9
3 A 1
4 A 4
5 B 8
6 B 0
7 B 7
8 B 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 5
   2 | 22
   3 | 23
   4 | 22
   5 | 14
   6 | 14
   7 | 25
   8 | 19
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch kg=8. Step
   through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 22) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 23) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 22) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 25) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 19) */
