/* Q214   6 kyu   Bundle the beacon calls
   Expanding one observation into many · radio bursts

   A radio operator files one confirmation for every complete bundle of calls in a recording. Spare
   calls cannot carry into the next recording.

   Set value to the number of nonoverlapping AB pairs in pulse, ignoring case. Count only adjacent A
   and B characters in that order.
   Split each value into complete blocks of 1. Write one row per full block with id and block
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
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A abAbABAb
2 A abXXab
3 A AbB
4 A ABABABAB
5 B AA
6 B zABaBab
7 B ABab
8 B aBABab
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
   1 | 3
   1 | 4
   2 | 1
   2 | 2
   3 | 1
   4 | 1
   4 | 2
   4 | 3
   4 | 4
   6 | 1
   6 | 2
   6 | 3
   7 | 1
   7 | 2
   8 | 1
   8 | 2
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   pulse=abAbABAb. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=19) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 3) */
