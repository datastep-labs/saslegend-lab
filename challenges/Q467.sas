/* Q467   6 kyu   A box of loose type
   Running totals by group · padded codes

   The workshop borrows metal digits to recreate a ticket collection. The owner needs a running
   count of pieces out on loan to each bench.

   Set value to the number of digits remaining after removing only the leading zeros from code. An
   all-zero code has length zero.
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
  INPUT id crew :$2. code :$32.;
  DATALINES;
1 A 12345678
2 A 00087654321
3 A 000
4 A 0123456
5 B 01234
6 B 8000
7 B 00123456
8 B 05
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 8
   2 | 16
   3 | 16
   4 | 22
   5 | 4
   6 | 8
   7 | 14
   8 | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch code=01234.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 22) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 15) */
