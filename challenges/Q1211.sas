/* Q1211   7 kyu   Five chalk marks on the oven
   Feasible production plans

   Ada and her brother have chalked five possible baking plans on the wall at Harbor Market. The
   oven is booked for two hours and the flour van is late.

   Choose one plan from work.sl_plans. A bread tray uses 3 kg of flour and 10 oven minutes and earns
   12 euros. A bun tray uses 2 kg and 15 minutes and earns 14 euros.
   Use at most 24 kg and 120 minutes. Return plan, flour, minutes and profit for the feasible plan
   earning the most. Break a tie with the smaller plan number.

   Output work.sl_result   plan (number), flour (number), minutes (number), profit (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 2.2. The case and data are original to SASLegend. */

/* Read first   Agnes Eggleston (1984)
   A Phosphate Product Mix Model Using the LP Procedure
   PDF page 1   https://support.sas.com/resources/papers/proceedings-archive/SUGI84/Sugi-84-17%20Eggleston.pdf#page=1
   Eggleston describes how several products compete for capacity in one production system.
   Why might the most profitable line on the wall be impossible to bake? */

/* Prepared inputs */
DATA work.sl_plans;
  INPUT plan bread buns;
  DATALINES;
1 8 0
2 0 8
3 4 6
4 6 3
5 2 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   plan | flour | minutes | profit
   4 | 24 | 105 | 114
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many oven minutes would plan 3 need?
   Run the program and open WORK.SL_RESULT in Libraries. Check the plan that uses
   exactly the available flour but runs beyond two hours.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (plan num, flour num, minutes num, profit num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=plan = 4 AND flour = 24 AND minutes = 105 AND profit = 114) */
