/* Q1222   5 kyu   Open the second window
   Parallel servers and independent clocks

   A volunteer opens a second window. The gate manager has one shared line and a promise to call
   each customer to the window that became available first.

   Use the arrival order in work.sl_line. Both windows start free at minute 0. Assign each visitor
   to the window with the earlier free time, even when both are idle. Break identical free times
   with window 1.
   Service starts when that window and the visitor are ready. Advance only the chosen clock by the
   time in service after the start. Return visitor, window, wait and finish in minutes.

   Output work.sl_result   visitor (number), window (number), wait (number), finish (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 20.6. The case and data are original to SASLegend. */

/* Read first   Danny Rithy (2016)
   Simulating Queuing Models in SAS
   PDF page 2   https://www.wuss.org/proceedings/2016/wuss2016.148.st.pdf#page=2
   Separate the number of servers from the measures of customer waiting and service time.
   Why do two independent clocks matter even when customers stand in one line? */

/* Prepared inputs */
DATA work.sl_line;
  INPUT visitor arrive service;
  DATALINES;
1 0 5
2 1 4
3 2 2
4 4 6
5 9 2
6 15 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   visitor | window | wait | finish
   1 | 1 | 0 | 5
   2 | 2 | 0 | 5
   3 | 1 | 3 | 7
   4 | 2 | 1 | 11
   5 | 1 | 0 | 11
   6 | 1 | 0 | 18
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Both windows finish at minute 5. Which window takes the third visitor?
   Run the program and open WORK.SL_RESULT in Libraries. After each visitor, only one of
   the two availability times should change.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (visitor num, window num, wait num, finish num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 1 AND window = 1 AND wait = 0 AND finish = 5) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 2 AND window = 2 AND wait = 0 AND finish = 5) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 3 AND window = 1 AND wait = 3 AND finish = 7) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 4 AND window = 2 AND wait = 1 AND finish = 11) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 5 AND window = 1 AND wait = 0 AND finish = 11) */
/* @assert row_count(work.sl_result, equals=1, where=visitor = 6 AND window = 1 AND wait = 0 AND finish = 18) */
