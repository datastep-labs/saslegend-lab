/* Q1239   2 kyu   Five days of fresh labels
   Dynamic lot sizing with a fixed setup fee

   The market needs a fresh supply of printed labels every day. Starting the press costs money, but
   labels can be printed early and stored overnight. When should the operator switch it on?

   Work.sl_days lists five daily demands in order. Start and finish with zero stock. A morning run
   can print any whole quantity and costs the flat fee in work.sl_press. Each unused label carried
   to the next day costs 1 euro per night. Never miss demand.
   Minimize total setup and storage cost. Break ties with fewer runs, then earlier run dates in
   sequence. Return one row per run with day, labels printed and total (the full five-day cost on
   each row).

   Output work.sl_result   day (number), labels (number), total (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 9.5. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1986)
   SAS/OR Software - A Decision Support System Prototype for Network Problems
   PDF page 5   https://support.sas.com/resources/papers/proceedings-archive/SUGI86/Sugi-11-19%20Cohen.pdf#page=5
   Cohen models production limits and the cost of carrying stock into a later period.
   How can a production run today serve several days of demand without paying another setup charge? */

/* Prepared inputs */
DATA work.sl_days;
  INPUT day demand;
  DATALINES;
1 4
2 3
3 6
4 2
5 7
;
RUN;

DATA work.sl_press;
  INPUT fee;
  DATALINES;
9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   day | labels | total
   1 | 7 | 32
   3 | 8 | 32
   5 | 7 | 32
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   A run on day 3 also makes all seven labels for day 5. What storage charge is due on
   those seven labels alone?
   Run the program and open WORK.SL_RESULT in Libraries. Total printed must be 22. Check
   each label’s nights in stock before you compare the setup fees.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (day num, labels num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=day = 1 AND labels = 7 AND total = 32) */
/* @assert row_count(work.sl_result, equals=1, where=day = 3 AND labels = 8 AND total = 32) */
/* @assert row_count(work.sl_result, equals=1, where=day = 5 AND labels = 7 AND total = 32) */
