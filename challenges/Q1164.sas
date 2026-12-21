/* Q1164   5 kyu   A view that waits
   DATA step views and deferred execution

   Sales staff keep a live list of paid orders. Making a fresh copy at breakfast leaves the list out
   of date by lunchtime.

   Make a DATA step view over work.sl_orders that keeps only orders where paid is 1 and computes
   amount as qty times price. Do not materialize the intermediate table.
   Read the view to create work.sl_result with one row per shop. Return shop, orders (paid order
   count) and revenue (sum of paid amounts). Include a paid order with quantity zero. Omit shops
   without paid orders.

   Output work.sl_result   shop (text), orders (number), revenue (number) */

/* Read first   Thomas E. Billings (2007)
   Enhance Your Programming with SAS DATA Step Views
   PDF page 1   https://www.wuss.org/proceedings/2007/wuss2007.app_billings_enhanceprogramming.ad.pdf#page=1
   Billings explains when a DATA step view runs. Compare defining a calculation with asking for its
   rows.
   At which point does a DATA step view process the source observations? */

/* Prepared inputs */
DATA work.sl_orders;
  INPUT shop :$1. paid qty price;
  DATALINES;
C 0 2 5
A 1 2 3
B 1 0 8
A 1 1 4
B 0 5 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   shop | orders | revenue
   A | 2 | 10
   B | 1 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which shop disappears entirely when the view is read?
   Pause after a read. Check that quantity zero creates a counted order and that shop C
   is absent.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (shop CHAR(1), orders num, revenue num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'A' AND orders = 2 AND revenue = 10) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'B' AND orders = 1 AND revenue = 0) */
