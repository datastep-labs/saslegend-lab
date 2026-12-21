/* Q444   4 kyu   A three-tape buffer
   Three-row moving windows · radio bursts

   A recorder retains decoded calls from three consecutive samples. Report the load as each new tape
   enters the buffer.

   Set value to the number of nonoverlapping AB pairs in pulse, ignoring case. Count only adjacent A
   and B characters in that order.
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
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A zABaBab
2 A AbB
3 A abAbABAb
4 A aBABab
5 B ABab
6 B AA
7 B abXXab
8 B ABABABAB
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 3
   2 | 4
   3 | 8
   4 | 8
   5 | 2
   6 | 2
   7 | 4
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch pulse=ABab.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 6) */
