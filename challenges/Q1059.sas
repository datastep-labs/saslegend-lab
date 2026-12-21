/* Q1059   6 kyu   The dispatch scorecard
   AUTONAME and statistics on selected variables

   One courier forgot the stopwatch but kept every delivery slip. The dispatcher needs both the
   workload and a typical trip time to plan tomorrow’s routes.

   Use PROC MEANS to total boxes and find the median minutes per run for each route in work.sl_runs.
   Missing minutes do not invalidate a box count.
   Return route, boxes_sum and mins_median. Use SAS automatic statistic names.

   Output work.sl_result   route (text), boxes_sum (number), mins_median (number) */

/* Read first   Andrew H. Karp (2004)
   Steps to Success with PROC MEANS
   PDF page 10   https://support.sas.com/resources/papers/proceedings/proceedings/sugi29/240-29.pdf#page=10
   Notice how separate analysis variables can receive different statistics and how AUTONAME builds
   the output names.
   Do the same records contribute to the two calculations? */

/* Prepared inputs */
DATA work.sl_runs;
  INPUT route :$1. boxes mins;
  DATALINES;
A 7 11
B 8 4
A 3 .
B 4 6
A 2 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   route | boxes_sum | mins_median
   A | 12 | 9
   B | 12 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the box total at route A?
   Run the program and open WORK.SL_RESULT in Libraries. Check that each measure
   contributes just the one statistic requested for it.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (route CHAR(1), boxes_sum num, mins_median num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'A' AND boxes_sum = 12 AND mins_median = 9) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'B' AND boxes_sum = 12 AND mins_median = 5) */
