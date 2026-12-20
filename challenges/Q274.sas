/* Q274   6 kyu   Watch changes · Above the floor
   Above the floor in watch changes

   Return hour of day on a 24-hour clock from the SAS datetime string stamp. Call this result value. For each
   record emit one row per complete block of 6 units in value. Number blocks from 1 within each id. Omit
   records with no complete block.

   Write work.sl_result with id, block.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   An explicit OUTPUT inside a loop can yield zero, one or several records from a single input.
   How many complete blocks fit when there is a remainder? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 01JAN2024:06:30:00
2 A 06JAN2024:04:00:00
3 A 03JAN2024:08:00:00
4 A 02JAN2024:00:20:00
5 B 08JAN2024:08:50:00
6 B 04JAN2024:04:59:59
7 B 07JAN2024:01:00:00
8 B 05JAN2024:06:30:00
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | block
   1 | 1
   3 | 1
   5 | 1
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=01JAN2024:06:30:00. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
