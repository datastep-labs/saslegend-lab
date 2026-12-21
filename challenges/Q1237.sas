/* Q1237   4 kyu   Pay for storage or work tomorrow?
   Production smoothing with carryover stock

   A visiting chef has booked three days of deliveries. The packing crew works cheaply on day one,
   but every box made early must spend a night in rented space.

   Work.sl_pack lists three days of demand, daily production capacity and cost per box. Start and
   finish with zero boxes in stock. Meet each day’s demand after that day’s production. Each box
   left overnight costs 1 euro per night.
   Choose nonnegative whole production quantities to minimize production plus storage cost. Break
   ties with fewer boxes on day 1, then day 2. Return made1, made2, made3 and cost.

   Output work.sl_result   made1 (number), made2 (number), made3 (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 2.6. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1986)
   SAS/OR Software - A Decision Support System Prototype for Network Problems
   PDF page 5   https://support.sas.com/resources/papers/proceedings-archive/SUGI86/Sugi-11-19%20Cohen.pdf#page=5
   Cohen models production limits and the cost of carrying stock into a later period.
   What forces you to make some of tomorrow’s boxes today even if storage is expensive? */

/* Prepared inputs */
DATA work.sl_pack;
  INPUT day demand capacity unit;
  DATALINES;
1 3 7 4
2 5 4 7
3 4 5 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   made1 | made2 | made3 | cost
   7 | 1 | 4 | 51
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many boxes must be in stock before day 2, even if the second shift works at full
   capacity?
   Run the program and open WORK.SL_RESULT in Libraries. Verify each night’s balance as
   well as total production. Negative inventory means a promised delivery was missed.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (made1 num, made2 num, made3 num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=made1 = 7 AND made2 = 1 AND made3 = 4 AND cost = 51) */
