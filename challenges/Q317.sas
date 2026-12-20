/* Q317   6 kyu   Ticket booth · Running line
   Running line in ticket booth

   Calculate the price of all seats after one voucher per purchase. Never charge less than zero. Call this
   result value. Return id and the cumulative sum as balance through that record. Start a new total in
   each crew. Use increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 2 3 2
2 A 1 5 7
3 A 2 4 0
4 A 1 9 3
5 B 2 5 1
6 B 3 3 1
7 B 4 2 4
8 B 2 4 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 4
   2 | 4
   3 | 12
   4 | 18
   5 | 9
   6 | 17
   7 | 21
   8 | 27
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=2,
   price=5, voucher=1. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 21) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 27) */
