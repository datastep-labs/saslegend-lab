/* Q159   6 kyu   Rungs on the dock ladder
   Expanding one observation into many · tide changes

   A dock worker marks one rung for every full interval the water travels. Number the rungs crossed
   on each watch.

   Measure the size of the change from before to after. Store its absolute magnitude as value,
   regardless of direction.
   Split each value into complete blocks of 4. Write one row per full block with id and block
   numbered from 1 within that id.
   Ignore any remainder. Write nothing when the record cannot fill one block.

   Output work.sl_result   id (number), block (number) */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   Watch a single observation expand into several output rows. Pay attention to which values change
   on successive loop iterations.
   Where inside a loop would you write one observation per completed unit? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. before after;
  DATALINES;
1 A 9 1
2 A 0 -1
3 A 1 7
4 A -4 4
5 B 4 4
6 B 3 -1
7 B -3 3
8 B 6 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | block
   1 | 1
   1 | 2
   3 | 1
   4 | 1
   4 | 2
   6 | 1
   7 | 1
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch before=9,
   after=1. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
