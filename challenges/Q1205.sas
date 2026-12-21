/* Q1205   6 kyu   Hire the press or buy juice?
   A fixed fee and a production limit

   The juice seller can rent a press by the day or buy bottles from the café next door. A school has
   asked for a quote at three possible order sizes.

   Treat each order in work.sl_juice as a separate day. Renting costs 54 euros plus 2 per bottle
   pressed, with room for at most 40 bottles. Bought bottles cost 4 each, with no limit.
   Fill the exact order. Minimize cost and avoid renting on a tie. Return day, made, bought and
   cost. All quantities are whole bottles.

   Output work.sl_result   day (number), made (number), bought (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 13.2. The case and data are original to SASLegend. */

/* Read first   Sherry Xu (2017)
   Key Components and Finished Products Inventory Optimization for a Multi-Echelon Assembly System
   PDF page 7   https://support.sas.com/resources/papers/proceedings17/SAS0593-2017.pdf#page=7
   The final example separates fixed and variable ordering costs and contrasts suppliers with
   different lead times.
   How much can the seller save on bottles before taking the daily rental fee into account? */

/* Prepared inputs */
DATA work.sl_juice;
  INPUT day bottles;
  DATALINES;
1 27
2 35
3 65
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   day | made | bought | cost
   1 | 0 | 27 | 108
   2 | 35 | 0 | 124
   3 | 40 | 25 | 234
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the largest possible saving on production in one day before the rental fee?
   Run the program and open WORK.SL_RESULT in Libraries. Check the day when the savings
   cover the rental charge exactly and the day above capacity.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (day num, made num, bought num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=day = 1 AND made = 0 AND bought = 27 AND cost = 108) */
/* @assert row_count(work.sl_result, equals=1, where=day = 2 AND made = 35 AND bought = 0 AND cost = 124) */
/* @assert row_count(work.sl_result, equals=1, where=day = 3 AND made = 40 AND bought = 25 AND cost = 234) */
