/* Q259   6 kyu   The loyalty booklet
   Expanding one observation into many · billing boundaries

   The box office gives a voucher for each complete bundle of monthly renewals. Print the voucher
   numbers for individual contracts before the post leaves.

   Set value to the number of first-of-month boundaries crossed between the ISO dates opened and
   closed. A full month need not have elapsed.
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
  INPUT id crew :$2. opened :$32. closed :$32.;
  DATALINES;
1 A 2024-02-29 2024-08-01
2 A 2024-02-28 2024-03-01
3 A 2023-10-25 2024-04-01
4 A 2024-12-31 2025-04-01
5 B 2024-03-02 2024-07-14
6 B 2024-01-07 2024-01-31
7 B 2024-01-31 2024-09-01
8 B 2024-01-11 2024-09-30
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
   4 | 1
   5 | 1
   7 | 1
   7 | 2
   8 | 1
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   opened=2024-02-29, closed=2024-08-01. Step through the calculation and compare with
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 2) */
