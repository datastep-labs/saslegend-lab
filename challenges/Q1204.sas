/* Q1204   7 kyu   Milk in sealed cases
   Whole packs and the cost of leftovers

   Eli promised the nursery stall 70 small bottles of milk. Three dairies are taking orders, but
   none will split a case and the extra bottles cannot be returned.

   Choose a single dairy from work.sl_milk. Each case holds pack bottles and costs euros. Buy the
   fewest whole cases from that dairy that cover 70 bottles.
   Minimize the total bill, then the number of spare bottles, then the dairy name alphabetically.
   Return dairy, cases, spare and total.

   Output work.sl_result   dairy (text), cases (number), spare (number), total (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 19.3. The case and data are original to SASLegend. */

/* Read first   Patrick Cardamone and David Brauer (1987)
   A SAS/ETS Software Forecasting and Inventory Planning System
   PDF page 3   https://support.sas.com/resources/papers/proceedings-archive/SUGI87/Sugi-12-54%20Cardamone%20Brauer.pdf#page=3
   The planning sheet distinguishes package quantity, supplier lead time and the reorder point.
   Which supplier would you pick if the dairies allowed you to open the cases first? */

/* Prepared inputs */
DATA work.sl_milk;
  INPUT dairy :$6. pack euros;
  DATALINES;
Hill 24 30
Farm 20 24
Mill 12 16
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   dairy | cases | spare | total
   Hill | 3 | 2 | 90
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many bottles will four sealed Farm cases contain?
   Run the program and open WORK.SL_RESULT in Libraries. Check whether the two suppliers
   quoting the same total have the same number of spare bottles.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (dairy CHAR(6), cases num, spare num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=dairy = 'Hill' AND cases = 3 AND spare = 2 AND total = 90) */
