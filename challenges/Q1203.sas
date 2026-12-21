/* Q1203   7 kyu   The chalkboard price
   A profit maximum with capped sales

   Mira has time to serve at most 60 bowls of soup before the tide turns. Three prices survived
   yesterday’s taste test. She has room for only one number on the chalkboard.

   Each row of work.sl_menu predicts demand at a different price in euros. Sell as many bowls as
   possible at that price, up to 60. Each bowl sold costs 2 euros to make.
   Choose the price with the highest profit after food costs. If profits tie, choose the lower
   price. Return price, sold and profit.

   Output work.sl_result   price (number), sold (number), profit (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 5.2. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1983)
   Introduction to Linear Programming with SAS
   PDF page 7   https://support.sas.com/resources/papers/proceedings-archive/SUGI83/Sugi-83-10%20Cohen.pdf#page=7
   The sensitivity discussion asks how a price can move before the best combination changes.
   What happens to the best price if the forecast for just one option improves? */

/* Prepared inputs */
DATA work.sl_menu;
  INPUT price demand;
  DATALINES;
4 100
6 55
8 30
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   price | sold | profit
   6 | 55 | 220
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many bowls can Mira actually sell at the 4 euro price?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the profit on the
   busiest day with the profit on the highest priced day.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (price num, sold num, profit num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=price = 6 AND sold = 55 AND profit = 220) */
