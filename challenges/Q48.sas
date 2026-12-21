/* Q48   4 kyu   One lap per crew
   DOW loop

   A rowing club wants to read out each crew’s result as soon as its final lap arrives. The timer
   sends a separate record for every lap.

   The input is sorted by crew. Read a whole crew in each outer DATA step iteration.
   Return one row per crew with its lap count in laps and total seconds in elapsed.

   Output work.sl_result   crew (text), laps (number), elapsed (number) */

/* Read first   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   Compare one trip through the outer DATA step with one trip through its inner loop. Identify the
   event that completes a group.
   Where does one group end and the next begin? */

/* Prepared inputs */
DATA work.sl_laps;
  INPUT crew :$5. seconds;
  DATALINES;
A 6
A 4
B 8
C 2
C 3
C 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | laps | elapsed
   A | 2 | 10
   B | 1 | 8
   C | 3 | 10
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_laps?
   If you use a DATA step, stop just after reading the first observation. Watch crew,
   seconds as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Read a whole crew per iteration. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(64), laps num, elapsed num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND laps = 2 AND elapsed = 10) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND laps = 1 AND elapsed = 8) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND laps = 3 AND elapsed = 10) */
