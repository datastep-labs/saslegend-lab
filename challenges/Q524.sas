/* Q524   3 kyu   Three orders at the bindery
   Three-row moving windows · year tracker

   Each customer orders a journal from New Year to a chosen date. Count the pages needed for the
   latest three orders on each binding machine.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-02-29
2 A 2024-01-02
3 A 2023-02-28
4 A 2023-01-01
5 B 2023-03-01
6 B 2024-01-01
7 B 2023-01-04
8 B 2024-03-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 60
   2 | 62
   3 | 121
   4 | 62
   5 | 60
   6 | 61
   7 | 65
   8 | 66
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2023-03-01. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 62) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 121) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 62) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 61) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 65) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 66) */
