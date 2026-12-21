/* Q479   4 kyu   Three ribbons in the drying rack
   Three-row moving windows · token stacks

   The rack carries up to three successive ribbons from a press. Calculate their combined printed
   length as the jobs come off the roller.

   Repeat token the number of times specified by copies. Use no separators. Set value to the total
   character count. Zero copies give zero characters.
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
