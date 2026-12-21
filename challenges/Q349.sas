/* Q349   3 kyu   Three hammers later
   Three-row moving windows · backup bids

   The manager follows the combined backup offers from the last three lots. A record price earlier
   in the auction should eventually fall away.

   Set value to the second largest known bid. Ignore missing bids. Two equal bids still take two
   positions.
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
  INPUT id crew :$2. bid1 bid2 bid3 bid4;
  DATALINES;
1 A 4 5 3 2
2 A 8 8 3 2
3 A 0 1 9 0
4 A 4 1 5 2
5 B 9 6 4 .
6 B 1 . 0 0
7 B 9 . . 6
8 B 8 9 7 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 4
   2 | 12
   3 | 13
   4 | 13
   5 | 6
   6 | 6
   7 | 12
   8 | 14
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bid1=9,
   bid2=6, bid3=4. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 14) */
