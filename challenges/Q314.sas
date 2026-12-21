/* Q314   4 kyu   The last three consignments
   Three-row moving windows · freight desk

   A packing machine is falling behind. The foreman estimates the immediate workload from the three
   latest shipments on each belt.

   For each shipment, calculate value as the number of intact parcels. Subtract damaged parcels from
   the total parcels.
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
  INPUT id crew :$2. parcels damaged;
  DATALINES;
1 A 5 1
2 A 8 2
3 A 8 0
4 A 8 4
5 B 7 1
6 B 3 2
7 B 10 2
8 B 3 3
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
   3 | 18
   4 | 18
   5 | 6
   6 | 7
   7 | 15
   8 | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch parcels=7,
   damaged=1. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND rolling = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND rolling = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND rolling = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND rolling = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND rolling = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND rolling = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND rolling = 9) */
