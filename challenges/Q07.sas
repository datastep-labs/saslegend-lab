/* Q07   7 kyu   Weekend orders
   Stacking tables with SET

   Two stallholders used the same roll of numbered tickets on different days. The bookkeeper needs
   to reconcile the weekend without losing a real sale.

   Stack Saturday and Sunday orders. Keep every transaction, even if an order_id appears on both
   days.
   Set day to Sat or Sun according to the source table.

   Output work.sl_result   day (text), order_id (number), qty (number) */

/* Read first   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 13   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=13
   Sketch the program data vector as the next observation arrives. Track which fields come from each
   input table.
   Which variables are refreshed when SET changes sources? */

/* Prepared inputs */
DATA work.sl_sat;
  INPUT order_id qty;
  DATALINES;
10 1
11 4
;
RUN;

DATA work.sl_sun;
  INPUT order_id qty;
  DATALINES;
10 2
12 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   day | order_id | qty
   Sat | 10 | 1
   Sat | 11 | 4
   Sun | 10 | 2
   Sun | 12 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_sat?
   If you use a DATA step, stop just after reading the first observation. Watch
   order_id, qty as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (day CHAR(64), order_id num, qty num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=day = 'Sat' AND order_id = 10 AND qty = 1) */
/* @assert row_count(work.sl_result, equals=1, where=day = 'Sat' AND order_id = 11 AND qty = 4) */
/* @assert row_count(work.sl_result, equals=1, where=day = 'Sun' AND order_id = 10 AND qty = 2) */
/* @assert row_count(work.sl_result, equals=1, where=day = 'Sun' AND order_id = 12 AND qty = 3) */
