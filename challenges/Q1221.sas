/* Q1221   7 kyu   The early queue
   An arrival sequence and a retained clock

   Someone complained about the queue at the market gate. The attendant wrote down arrival and
   service times, but nobody recorded how long people waited.

   There is one counter, free at minute 0. Read work.sl_line in arrival order. Arrive is the arrival
   minute and service is the time needed in minutes. Serve each visitor as soon as both the visitor
   and the counter are ready.
   Return visitor, begin_at, wait and finish. A visitor may start exactly when the preceding visitor
   leaves.

   Output work.sl_result   visitor (number), begin_at (number), wait (number), finish (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 20.2. The case and data are original to SASLegend. */

/* Read first   Danny Rithy (2016)
   Simulating Queuing Models in SAS
   PDF page 1   https://www.wuss.org/proceedings/2016/wuss2016.148.st.pdf#page=1
   Read how an arrival moves through a queue to a service station.
   When can a gap between arrivals erase a queue that was building up? */

/* Prepared inputs */
DATA work.sl_line;
  INPUT visitor arrive service;
  DATALINES;
1 0 5
2 1 4
3 2 2
4 12 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   visitor | begin_at | wait | finish
   1 | 0 | 0 | 5
   2 | 5 | 4 | 9
   3 | 9 | 7 | 11
   4 | 12 | 0 | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If the first visitor leaves at minute 5, how long has visitor 2 waited?
   Run the program and open WORK.SL_RESULT in Libraries. Check the visitor who arrives
   after a quiet minute. No waiting time can be negative.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (visitor num, begin_at num, wait num, finish num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 1 AND begin_at = 0 AND wait = 0 AND finish = 5) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 2 AND begin_at = 5 AND wait = 4 AND finish = 9) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 3 AND begin_at = 9 AND wait = 7 AND finish = 11) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 4 AND begin_at = 12 AND wait = 0 AND finish = 15) */
