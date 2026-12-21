/* Q1182   6 kyu   The middle half
   First and third quartiles with PCTLDEF=5

   The ticket office has timed eight queues. A manager wants to describe a routine wait without
   letting the fastest and slowest visits dominate the story.

   Use PROC UNIVARIATE with percentile definition 5 on work.sl_waits. The eight values are known.
   With this definition and eight observations, the lower quartile averages positions 2 and 3 and
   the upper averages positions 6 and 7 after sorting.
   Return one row with q1, q3 and iqr, the difference between the upper and lower quartiles.

   Output work.sl_result   q1 (number), q3 (number), iqr (number) */

/* Read first   Joseph J. Guido (2009)
   Guido's Guide to PROC UNIVARIATE - A Tutorial for SAS Users
   PDF page 3   https://saslexicon.org/NESUG/2009/SA07.pdf#page=3
   Read the median and quartiles in the example output. Compare the distance between quartiles with
   the range of the whole sample.
   Which observations describe the spread of the central half of the sample? */

/* Prepared inputs */
DATA work.sl_waits;
  INPUT wait;
  DATALINES;
18
2
6
8
14
4
16
10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   q1 | q3 | iqr
   5 | 15 | 10
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the upper quartile of these eight waits?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the central spread
   excludes the influence of the two extreme endpoints.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (q1 num, q3 num, iqr num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=q1 = 5 AND q3 = 15 AND iqr = 10) */
