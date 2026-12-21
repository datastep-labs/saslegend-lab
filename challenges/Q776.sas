/* Q776   5 kyu   A few euros short
   Many-to-one merge · ticket booth

   Each booth has a different promotion. The cashier wants to tell each party how much more it would
   take to qualify.

   Calculate value as the charge for all seats in a purchase. Apply one voucher to the whole
   purchase and never charge less than zero.
   Find the target for each row’s crew in work.sl_rules. Set shortfall to the extra amount needed to
   reach that target.
   Use zero if the target is already reached. Return id and shortfall for every record.

   Output work.sl_result   id (number), shortfall (number) */

/* Related reading   Arthur L. Carpenter (2015)
   DATA Step Merging Techniques: From Basic to Innovative
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.087.at.pdf#page=2
   Draw the two input columns side by side for a single key. Decide what to keep when only one table
   contributes a row.
   How many detail records can use the same matching rule? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 1 5 7
2 A 1 9 3
3 A 2 4 0
4 A 3 3 1
5 B 2 4 2
6 B 2 5 1
7 B 2 3 2
8 B 4 2 4
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 8
B 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | shortfall
   1 | 8
   2 | 2
   3 | 0
   4 | 0
   5 | 3
   6 | 0
   7 | 5
   8 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=2,
   price=4, voucher=2. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, shortfall num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND shortfall = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 5) */
