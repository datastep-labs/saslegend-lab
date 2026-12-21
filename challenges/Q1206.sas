/* Q1206   7 kyu   The last call for supplies
   Replenishment in whole packs

   The wholesaler calls once before the weekend. Nia has a shelf count, a van already on its way and
   several bags promised to regular customers.

   Prepare an order for every item in work.sl_pantry. Available units are shelf plus incoming less
   promised. Aim to cover days of demand at pace units per day and finish with buffer units.
   Buy the fewest whole packs of size pack to reach that target. Never return stock. Return item,
   packs and units, where units is the number purchased.

   Output work.sl_result   item (text), packs (number), units (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 19.3. The case and data are original to SASLegend. */

/* Read first   Patrick Cardamone and David Brauer (1987)
   A SAS/ETS Software Forecasting and Inventory Planning System
   PDF page 3   https://support.sas.com/resources/papers/proceedings-archive/SUGI87/Sugi-12-54%20Cardamone%20Brauer.pdf#page=3
   The planning sheet distinguishes package quantity, supplier lead time and the reorder point.
   Which quantities are already available to cover demand before you place another order? */

/* Prepared inputs */
DATA work.sl_pantry;
  INPUT item :$6. shelf incoming promised days pace buffer pack;
  DATALINES;
Rice 18 12 3 4 6 5 5
Pears 30 0 2 3 7 4 6
Oats 6 0 0 3 4 4 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   item | packs | units
   Rice | 1 | 5
   Pears | 0 | 0
   Oats | 3 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many units of rice are available before buying another pack?
   Run the program and open WORK.SL_RESULT in Libraries. If a pack is ordered, buying
   one fewer must leave the item below target.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (item CHAR(6), packs num, units num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=item = 'Rice' AND packs = 1 AND units = 5) */
/* @assert row_count(work.sl_result, equals=1, where=item = 'Pears' AND packs = 0 AND units = 0) */
/* @assert row_count(work.sl_result, equals=1, where=item = 'Oats' AND packs = 3 AND units = 12) */
