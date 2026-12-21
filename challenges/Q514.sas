/* Q514   3 kyu   The last three market visits
   Three-row moving windows · market weeks

   Reward points match the day’s position in the market week. Work out what each stall owes for its
   latest three sales whenever a customer leaves.

   Read the ISO date stamp. Set value to the weekday number, with Sunday equal to 1 and Saturday
   equal to 7.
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
1 A 2024-01-02
2 A 2024-01-05
3 A 2024-01-06
4 A 2024-01-01
5 B 2024-01-04
6 B 2024-01-13
7 B 2024-01-03
8 B 2024-01-07
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | rolling
   1 | 3
   2 | 9
   3 | 16
   4 | 15
   5 | 5
   6 | 12
   7 | 16
   8 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-01-04. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 12) */
