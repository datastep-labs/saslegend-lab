/* Q1240   1 kyu   Shut down on Wednesday?
   Dynamic programming with inventory and startup state

   Wednesday power will cost more than twice the usual rate. Mira wants to shut the packing line for
   a day. The engineer warns that a cold restart might wipe out the saving.

   Plan the five days in work.sl_week. Start with the line off and no stock. Each day make a whole
   number from zero to capacity and pay unit euros per box made. Meet demand that day from opening
   stock and production. Keep 0 to 4 boxes overnight at 2 euros per box and finish day 5 empty.
   Pay the start_fee in work.sl_switch whenever you produce after a zero-production day or start
   from off on day 1. A day with no production turns the line off. Minimize total cost, breaking
   ties by choosing fewer boxes on the earliest day where plans differ.
   Return day, made, stock (closing boxes), daily (production plus storage and startup that day) and
   total (full five-day cost on every row).

   Output work.sl_result   day (number), made (number), stock (number), daily (number), total
   (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 9.8. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1986)
   SAS/OR Software - A Decision Support System Prototype for Network Problems
   PDF page 5   https://support.sas.com/resources/papers/proceedings-archive/SUGI86/Sugi-11-19%20Cohen.pdf#page=5
   Cohen models production limits and the cost of carrying stock into a later period.
   If two plans end a day with the same stock, what could make one more expensive to continue
   tomorrow? */

/* Prepared inputs */
DATA work.sl_week;
  INPUT day demand capacity unit;
  DATALINES;
1 3 6 4
2 5 6 6
3 1 6 14
4 6 5 3
5 4 6 6
;
RUN;

DATA work.sl_switch;
  INPUT start_fee;
  DATALINES;
4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   day | made | stock | daily | total
   1 | 4 | 1 | 22 | 107
   2 | 6 | 2 | 40 | 107
   3 | 0 | 1 | 2 | 107
   4 | 5 | 0 | 19 | 107
   5 | 4 | 0 | 24 | 107
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If the line stays off on day 3, how many boxes must be ready at the end of day 2 at a
   minimum?
   Run the program and open WORK.SL_RESULT in Libraries. Rebuild the invoice from your
   selected daily quantities. Account for each restart and verify the last stock is
   zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (day num, made num, stock num, daily num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=day = 1 AND made = 4 AND stock = 1 AND daily = 22 AND total = 107) */
/* @assert row_count(work.sl_result, equals=1, where=day = 2 AND made = 6 AND stock = 2 AND daily = 40 AND total = 107) */
/* @assert row_count(work.sl_result, equals=1, where=day = 3 AND made = 0 AND stock = 1 AND daily = 2 AND total = 107) */
/* @assert row_count(work.sl_result, equals=1, where=day = 4 AND made = 5 AND stock = 0 AND daily = 19 AND total = 107) */
/* @assert row_count(work.sl_result, equals=1, where=day = 5 AND made = 4 AND stock = 0 AND daily = 24 AND total = 107) */
