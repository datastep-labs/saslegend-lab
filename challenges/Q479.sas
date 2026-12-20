/* Q479   4 kyu   Token stacks · Sliding totals
   Sliding totals in token stacks

   Repeat the token the indicated number of times with no separators, then measure its length. Zero copies
   produce zero. Call this result value. Return id and rolling, the sum of this value and at most two
   immediately preceding values in the crew. Use the rows available at the start. Use increasing id order
   within each crew.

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
  INPUT id crew :$2. token :$32. copies;
  DATALINES;
1 A ABCD 2
2 A z 0
3 A xy 3
4 A AB 4
5 B OK 2
6 B flux 1
7 B abc 2
8 B w 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 8
   2 | 8
   3 | 14
   4 | 14
   5 | 4
   6 | 8
   7 | 14
   8 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch token=OK,
   copies=2. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 11) */
