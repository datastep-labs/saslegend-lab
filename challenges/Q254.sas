/* Q254   6 kyu   Stamp the traveller’s card
   Expanding one observation into many · calendar nights

   The inn awards a stamp for every complete block of nights in a booking. A guest has two cards and
   the clerk must keep each stay separate.

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
   Split each value into complete blocks of 6. Write one row per full block with id and block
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-04-04 2024-04-10
2 A 2024-12-29 2025-01-02
3 A 2024-06-11 2024-06-15
4 A 2024-02-26 2024-03-03
5 B 2024-01-31 2024-02-01
6 B 2025-02-21 2025-03-01
7 B 2024-02-29 2024-02-29
8 B 2024-01-30 2024-02-07
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | block
   1 | 1
   4 | 1
   6 | 1
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   arrive=2024-04-04, leave=2024-04-10. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
