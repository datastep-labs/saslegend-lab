/* Q1181   7 kyu   Middle of the journey
   Median and range with PROC UNIVARIATE

   A train operator is revising its advertised journey time. A few journeys took unusually long, and
   some conductors never started the clock.

   Use PROC UNIVARIATE to describe the known values of minutes in work.sl_trips. Save one row with
   trips (known count), middle (median) and spread (largest minus smallest).
   Ignore missing values. If the count is even, average the middle two values. Include a trip of
   zero minutes.

   Output work.sl_result   trips (number), middle (number), spread (number) */

/* Read first   Joseph J. Guido (2009)
   Guido's Guide to PROC UNIVARIATE - A Tutorial for SAS Users
   PDF page 2   https://saslexicon.org/NESUG/2009/SA07.pdf#page=2
   Compare the basic statistical measures with the quantiles in the standard report. Identify which
   statistics describe position and which describe spread.
   Which two observations define the median when there are four known values? */

/* Prepared inputs */
DATA work.sl_trips;
  INPUT trip minutes;
  DATALINES;
1 9
2 0
3 5
4 .
5 40
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   trips | middle | spread
   4 | 7 | 40
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the middle of the four known durations?
   Run the program and open WORK.SL_RESULT in Libraries. Check that one outlier can
   change the range far more than it changes the median.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (trips num, middle num, spread num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=trips = 4 AND middle = 7 AND spread = 40) */
