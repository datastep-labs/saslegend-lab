/* Q484   4 kyu   Calendar nights · Sliding totals
   Sliding totals in calendar nights

   Calculate nights between arrival and departure using ISO dates. A same-day stay has zero nights. Call this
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-04-04 2024-04-10
2 A 2024-02-26 2024-03-03
3 A 2024-01-30 2024-02-07
4 A 2024-06-11 2024-06-15
5 B 2025-02-21 2025-03-01
6 B 2024-01-31 2024-02-01
7 B 2024-12-29 2025-01-02
8 B 2024-02-29 2024-02-29
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 6
   2 | 12
   3 | 20
   4 | 18
   5 | 8
   6 | 9
   7 | 13
   8 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2025-02-21, leave=2025-03-01. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 5) */
