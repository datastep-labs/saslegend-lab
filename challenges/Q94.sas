/* Q94   6 kyu   Rain gauges · Above the floor
   Above the floor in rain gauges

   Add the three rain measurements. Treat each missing reading as zero, even if all three are missing. Call
   this result value. For each record emit one row per complete block of 6 units in value. Number blocks
   from 1 within each id. Omit records with no complete block.

   Write work.sl_result with id, block.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   An explicit OUTPUT inside a loop can yield zero, one or several records from a single input.
   How many complete blocks fit when there is a remainder? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. dawn noon dusk;
  DATALINES;
1 A 1 5 .
2 A 0 . 4
3 A 1 . .
4 A 2 2 0
5 B 2 . 4
6 B 3 1 4
7 B . . .
8 B . 8 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | block
   1 | 1
   5 | 1
   6 | 1
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch dawn=1,
   noon=5, dusk=.. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, block num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
