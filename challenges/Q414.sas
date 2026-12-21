/* Q414   4 kyu   A quick form check
   Three-row moving windows · laser gates

   The coach uses a combined score from the latest three starts. The first runner of another team
   must not inherit the previous team’s points.

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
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
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A Xxy
2 A abcdeX
3 A 1234567x
4 A ABCDEXX
5 B 123Xx
6 B abc
7 B abcdeFGX
8 B abCx
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 1
   2 | 7
   3 | 15
   4 | 20
   5 | 4
   6 | 4
   7 | 12
   8 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   signal=123Xx. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 12) */
