/* Q1213   5 kyu   The bun tin rental
   Fixed setup cost with a minimum order

   Ada’s bun tins are missing. A neighbor will lend a set for a single fee, and the café has already
   paid for a minimum number of bread trays.

   The row in work.sl_tins gives kg of flour, oven minutes, required bread trays, the one-time
   rental fee and the profit per bun tray before rental. Bread uses 3 kg and 10 minutes per tray and
   earns 12 euros. Buns use 2 kg and 15 minutes.
   Choose whole trays within the resource limits and bake at least the required bread. Pay the fee
   once if you make any buns. Maximize net profit, breaking ties with fewer buns. Return bread,
   buns, rent (amount paid) and profit.

   Output work.sl_result   bread (number), buns (number), rent (number), profit (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 13.2. The case and data are original to SASLegend. */

/* Read first   Agnes Eggleston (1984)
   A Phosphate Product Mix Model Using the LP Procedure
   PDF page 2   https://support.sas.com/resources/papers/proceedings-archive/SUGI84/Sugi-84-17%20Eggleston.pdf#page=2
   Notice how separate production and transfer figures enter the plant’s objective.
   Which production cost disappears completely when the first bun tray is removed from a one-tray
   order? */

/* Prepared inputs */
DATA work.sl_tins;
  INPUT flour minutes required fee margin;
  DATALINES;
24 120 3 30 14
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   bread | buns | rent | profit
   8 | 0 | 0 | 96
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If Ada bakes six bun trays, how much rental will she pay?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the café’s bread
   order is filled even when buns look much more attractive.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (bread num, buns num, rent num, profit num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=bread = 8 AND buns = 0 AND rent = 0 AND profit = 96) */
