/* Q1227   6 kyu   The bridge might close
   A robust commitment across failure scenarios

   A ferry strike, a bridge closure or a road diversion could cut off the morning market. The
   council will fund one backup plan, provided it works under every listed disruption.

   Each row of work.sl_backup gives the cost of a plan and how many traders it can serve in each of
   three separate disruptions. Guarantee places for 80 traders in any one disruption, including
   exactly 80.
   Among feasible plans, minimize cost, breaking a tie with the smaller plan number. Return plan,
   cost and reserve, the fewest seats left above 80 in any disruption.

   Output work.sl_result   plan (number), cost (number), reserve (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 16.5. The case and data are original to SASLegend. */

/* Read first   Shahrzad Azizzadeh (2017)
   Using SAS/OR Software to Optimize the Capacity Expansion Plan of a Robust Oil Products
   Distribution Network
   PDF page 2   https://support.sas.com/resources/papers/proceedings17/SAS0681-2017.pdf#page=2
   A design chosen today must work under several possible failures and demand changes.
   When is an average a dangerous way to judge a guarantee? */

/* Prepared inputs */
DATA work.sl_backup;
  INPUT plan cost strike bridge road;
  DATALINES;
1 400 112 77 103
2 510 80 96 88
3 550 95 92 90
4 490 99 84 78
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   plan | cost | reserve
   2 | 510 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the weakest capacity of plan 1?
   Run the program and open WORK.SL_RESULT in Libraries. A reserve of zero is a valid
   guarantee. A negative reserve fails the promise.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (plan num, cost num, reserve num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=plan = 2 AND cost = 510 AND reserve = 0) */
