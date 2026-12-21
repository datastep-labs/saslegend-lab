/* Q1223   4 kyu   Is the extra cashier worth it?
   Compare two service policies on identical arrivals

   The gate can hire a second cashier for 20 euros. Mira values each minute a visitor spends waiting
   at one euro. Can the extra cashier earn that fee back?

   Replay work.sl_gate in order with one counter and again with two, all free at minute 0. Each
   visitor starts at the later of arrive and the earliest available counter time. Update just that
   counter to the start plus service. Break counter ties by lower number.
   For each plan add one euro per minute waited across all visitors and a flat 20 euros only for the
   two-counter plan. Return counters, waiting (total minutes) and cost for the cheaper plan. Keep
   one counter on a tie.

   Output work.sl_result   counters (number), waiting (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 21.7. The case and data are original to SASLegend. */

/* Read first   Richard H. Fleming (1993)
   MONTE-A Risk Analysis Program
   PDF page 1   https://support.sas.com/resources/papers/proceedings-archive/SUGI93/Sugi-93-90%20Fleming.pdf#page=1
   Fleming weighs the quality of service against operating expenses when outcomes are uncertain.
   Why should the same set of visitors be used in both staffing experiments? */

/* Prepared inputs */
DATA work.sl_gate;
  INPUT arrive service;
  DATALINES;
0 5
1 4
2 2
4 6
9 2
15 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   counters | waiting | cost
   2 | 4 | 24
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many minutes of waiting must a second cashier save to be strictly worthwhile?
   Run the program and open WORK.SL_RESULT in Libraries. Compare only waiting time
   before service. Charging for time at the counter inflates both costs.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (counters num, waiting num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=counters = 2 AND waiting = 4 AND cost = 24) */
