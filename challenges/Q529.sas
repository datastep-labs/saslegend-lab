/* Q529   3 kyu   Port windows · Sliding totals
   Sliding totals in port windows

   Count operating days in the inclusive interval lo through hi. A reversed interval covers zero days. Call
   this result value. Return id and rolling, the sum of this value and at most two immediately preceding
   values in the crew. Use the rows available at the start. Use increasing id order within each crew.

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
  INPUT id crew :$2. lo hi;
  DATALINES;
1 A 2 9
2 A 7 10
3 A 8 2
4 A 1 6
5 B 6 9
6 B 1 8
7 B 3 8
8 B 6 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 8
   2 | 12
   3 | 12
   4 | 10
   5 | 4
   6 | 12
   7 | 18
   8 | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch lo=6, hi=9.
   Step through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 15) */
