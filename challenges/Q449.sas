/* Q449   3 kyu   The last three racks in line
   Three-row moving windows · abandoned bins

   A van stages up to three consecutive racks at once. Count the slots on board after every new rack
   arrives.

   Set value to the number of comma-separated positions in bins. Empty positions count, including
   those at the edges. No field is quoted.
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
  INPUT id crew :$2. bins :$32.;
  DATALINES;
1 A D,
2 A A,,B
3 A ,B,C,
4 A X
5 B ,P
6 B Q
7 B ,,,
8 B ,,Z
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 2
   2 | 5
   3 | 9
   4 | 8
   5 | 2
   6 | 3
   7 | 7
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bins=,P.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 8) */
