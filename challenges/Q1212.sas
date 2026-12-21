/* Q1212   6 kyu   A better mix before sunrise
   Integer product mix with two resource limits

   Ada rubs out the five plans on the bakery wall. She bets a better mix exists if you can find it
   before she starts kneading.

   Choose any nonnegative whole numbers of bread and bun trays. One bread tray uses 3 kg of flour
   and 10 oven minutes and earns 12 euros. One bun tray uses 2 kg and 15 minutes and earns 14 euros.
   Work.sl_kitchen gives the total flour and minutes available. Sell all you bake. Maximize profit
   within both limits. On a tie prefer fewer bread trays. Return bread, buns, profit and unused (kg
   of flour left).

   Output work.sl_result   bread (number), buns (number), profit (number), unused (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 2.2. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1983)
   Introduction to Linear Programming with SAS
   PDF page 2   https://support.sas.com/resources/papers/proceedings-archive/SUGI83/Sugi-83-10%20Cohen.pdf#page=2
   Cohen credits Harvey M. Wagner and shows how a product mix becomes an objective subject to
   limits.
   How would you recognize the best plan if the list of candidates were empty to begin with? */

/* Prepared inputs */
DATA work.sl_kitchen;
  INPUT flour minutes;
  DATALINES;
24 120
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   bread | buns | profit | unused
   3 | 6 | 120 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   After making three bread trays, how many minutes are left for buns?
   Run the program and open WORK.SL_RESULT in Libraries. Verify the winning plan fits
   both limits and cannot take one more tray of either type.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (bread num, buns num, profit num, unused num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=bread = 3 AND buns = 6 AND profit = 120 AND unused = 3) */
