/* Q1142   5 kyu   The shared power bill
   Double DOW with a guarded denominator

   Tenants share a building’s electricity bill in proportion to their readings. The landlord must
   finish adding up a whole building before quoting anyone a share.

   The input work.sl_power is sorted by building. Use two DOW loops to compute each unit’s
   percentage of the total known kWh for its building.
   Return unit and pct as a number from 0 to 100. Keep every unit. Leave pct missing when its
   reading is missing or the building total is zero.

   Output work.sl_result   unit (number), pct (number) */

/* Read first   Fuad J. Foty (2012)
   The DOW Loop: A Smarter Approach to Your Existing Code
   PDF page 3   https://support.sas.com/resources/papers/proceedings12/052-2012.pdf#page=3
   Compare a separate summary and merge with two passes inside a single DATA step. Track the
   statistic between the two loops.
   Why must the building total be available before evaluating the first unit? */

/* Prepared inputs */
DATA work.sl_power;
  INPUT building :$1. unit kwh;
  DATALINES;
A 1 1
A 2 3
A 3 .
B 4 0
B 5 0
C 6 8
C 7 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   unit | pct
   1 | 25
   2 | 75
   3 | .
   4 | .
   5 | .
   6 | 100
   7 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Why does unit 7 receive zero while unit 4 receives a dot?
   Pause after a read. Check that the result has seven rows, including both units in
   building B.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (unit num, pct num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 1 AND pct = 25) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 2 AND pct = 75) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 3 AND pct = .) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 4 AND pct = .) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 5 AND pct = .) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 6 AND pct = 100) */
/* @assert row_count(work.sl_result, equals=1, where=unit = 7 AND pct = 0) */
