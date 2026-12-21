/* Q309   6 kyu   Certificates from the control room
   Expanding one observation into many · signal quorum

   Each complete set of clear receiver readings on a test earns a numbered certificate. Incomplete
   sets cannot be carried into another flight.

   Set value to the number of readings among r1, r2 and r3 that meet or exceed the row’s positive
   limit. Ignore missing readings.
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
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A 5 6 7 6
2 A 4 . 9 4
3 A . 1 5 5
4 A 1 1 1 3
5 B 9 8 7 7
6 B 9 9 9 7
7 B 4 . 6 5
8 B 3 3 3 3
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
   2 | 1
   2 | 2
   3 | 1
   5 | 1
   5 | 2
   5 | 3
   6 | 1
   6 | 2
   6 | 3
   7 | 1
   8 | 1
   8 | 2
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 2 in your program?
   If you use a DATA step, pause after SET with the condition id = 2. Watch r1=4, r2=.,
   r3=9. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 3) */
