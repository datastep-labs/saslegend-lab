/* Q459   4 kyu   Three groups by the counter
   Three-row moving windows · badge suffixes

   Each gate has a waiting area for its three most recent groups. Keep track of their combined meal
   orders as the line moves.

   Set value to the integer represented by the last hyphen-separated part of badge. Ignore leading
   zeros in that part.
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
  INPUT id crew :$2. badge :$32.;
  DATALINES;
1 A R-A-4
2 A Q-6
3 A E-006
4 A N-0
5 B W-01
6 B NE-X-08
7 B S-004
8 B Z-008
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 4
   2 | 10
   3 | 16
   4 | 12
   5 | 1
   6 | 9
   7 | 13
   8 | 20
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch badge=W-01.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 20) */
