/* Q317   6 kyu   When to empty the till
   Running totals by group · ticket booth

   Ushers collect cash between performances. They need a running figure for each till so they can
   plan their next round.

   Calculate value as the charge for all seats in a purchase. Apply one voucher to the whole
   purchase and never charge less than zero.
   In increasing id order within each crew, add each value to a running balance. Start at zero for
   each new crew. Return id and balance after every addition.

   Output work.sl_result   id (number), balance (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=7
   Watch the same variable at the top and bottom of successive DATA step iterations. Which
   statements make its previous value survive?
   When does a sum statement retain its previous value, and when should you reset it? */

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
