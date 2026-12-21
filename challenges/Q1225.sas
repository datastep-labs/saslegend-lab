/* Q1225   3 kyu   The four bells
   Integer shift coverage at minimum cost

   A bell divides the trading day into four periods. The organizer needs a roster that keeps every
   entrance covered, with enough cash left to pay the cleanup crew.

   Work.sl_roster gives minimum staff in periods p1 through p4 and the price full_fee of a full-day
   shift. An early shift covers periods 1 and 2 for 48 euros. A middle shift covers 2 and 3 for 55.
   A late shift covers 3 and 4 for 40. A full shift covers all four.
   Choose nonnegative whole counts meeting every minimum at the lowest total cost. On ties prefer
   fewer full, early, middle, then late shifts. Return early, middle, late, full and cost. All wages
   are positive.

   Output work.sl_result   early (number), middle (number), late (number), full (number), cost
   (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.7. The case and data are original to SASLegend. */

/* Read first   Radhika V. Kulkarni (1991)
   Scheduling with the CPM Procedure
   PDF page 5   https://support.sas.com/resources/papers/proceedings-archive/SUGI91/Sugi-91-118%20Kulkarni.pdf#page=5
   Compare the unconstrained completion date with a schedule that respects resource limits.
   Can a longer shift remove the need for two separate contracts? */

/* Prepared inputs */
DATA work.sl_roster;
  INPUT p1 p2 p3 p4 full_fee;
  DATALINES;
3 5 6 2 83
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   early | middle | late | full | cost
   0 | 2 | 1 | 3 | 399
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many additional staff are needed in period 3 after hiring three full shifts and
   two middle shifts?
   Run the program and open WORK.SL_RESULT in Libraries. Test the fourth period as well
   as the peak. A cheap roster can leave the closing crew short.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (early num, middle num, late num, full num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=early = 0 AND middle = 2 AND late = 1 AND full = 3 AND cost = 399) */
