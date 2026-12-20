/* Q09   6 kyu   A new store, an old total
   Retained totals and BY groups

   Each store starts at zero. Keep each sale and compute total within store. Returns reduce the total.

   Use work.sl_sales. Create the following output.
   work.sl_running   sale_id, store, amount, total
   Choose Test or Attempt in SASLegend. */

/* Read first   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   What should persist within a group? */

/* Prepared inputs */
DATA work.sl_sales;
  INPUT sale_id store :$8. amount;
  DATALINES;
1 A 12
2 A -2
3 B 7
4 B 3
5 C 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_running;
QUIT;

/* Expected output
   work.sl_running
   sale_id | store | amount | total
   1 | A | 12 | 12
   2 | A | -2 | 10
   3 | B | 7 | 7
   4 | B | 3 | 10
   5 | C | 4 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_sales?
   If you use a DATA step, stop just after reading the first observation. Watch sale_id,
   store, amount as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
DATA work.sl_running;
  SET work.sl_sales;
  LENGTH total 8;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_running, equals=5) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 1 AND store = 'A' AND amount = 12 AND total = 12) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 2 AND store = 'A' AND amount = -2 AND total = 10) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 3 AND store = 'B' AND amount = 7 AND total = 7) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 4 AND store = 'B' AND amount = 3 AND total = 10) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 5 AND store = 'C' AND amount = 4 AND total = 4) */
