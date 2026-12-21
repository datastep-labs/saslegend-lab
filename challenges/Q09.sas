/* Q09   6 kyu   A new store, an old total
   Retained totals and BY groups

   The new cashier carries yesterday’s till sheet from one shop to the next. At closing, the second
   manager spots another store’s money in her running total.

   Keep every sale in the supplied order. Calculate total as the running sum of amount within each
   store.
   Start over at each new store. A return reduces that store’s total.

   Output work.sl_running   sale_id (number), store (text), amount (number), total (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=7
   Watch the same variable at the top and bottom of successive DATA step iterations. Which
   statements make its previous value survive?
   What makes the running total survive from one observation to the next? */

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
/* Your code here. Create work.sl_running. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_running)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_running (sale_id num, store CHAR(64), amount num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_running, equals=5) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 1 AND store = 'A' AND amount = 12 AND total = 12) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 2 AND store = 'A' AND amount = -2 AND total = 10) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 3 AND store = 'B' AND amount = 7 AND total = 7) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 4 AND store = 'B' AND amount = 3 AND total = 10) */
/* @assert row_count(work.sl_running, equals=1, where=sale_id = 5 AND store = 'C' AND amount = 4 AND total = 4) */
