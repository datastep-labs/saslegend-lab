/* Q1173   6 kyu   Separate score ladders
   BY groups and percentage ranks

   The hill course takes longer than the flat circuit. Organizers promised that runners would be
   placed only against others who ran the same route.

   Work.sl_trials is sorted by course. Use PROC RANK to rank the smallest known result first within
   each course and report the percentile rank as 100 times position divided by the number of known
   results in that course.
   Use the highest position occupied by a tie. Return run and pct. Missing results keep a missing
   pct.

   Output work.sl_result   run (number), pct (number) */

/* Read first   Jonas V. Bilenas (2009)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 12   https://saslexicon.org/NESUG/2009/AP01.pdf#page=12
   Look at Bilenas’s use of a BY statement to compute separate ranks. Check which values contribute
   to each group’s denominator.
   Which observations supply the denominator when each course has a different number of finishes? */

/* Prepared inputs */
DATA work.sl_trials;
  INPUT course :$1. run result;
  DATALINES;
A 1 4
A 2 7
A 3 4
A 4 9
B 5 6
B 6 .
B 7 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   run | pct
   1 | 50
   2 | 75
   3 | 50
   4 | 100
   5 | 100
   6 | .
   7 | 50
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which percentage belongs to a result of 4 on course A?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the best numerical
   result on B uses a denominator of two, even with three input rows.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (run num, pct num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=run = 1 AND pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=run = 2 AND pct = 75) */
/* @assert row_count(work.sl_result, equals=1, where=run = 3 AND pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=run = 4 AND pct = 100) */
/* @assert row_count(work.sl_result, equals=1, where=run = 5 AND pct = 100) */
/* @assert row_count(work.sl_result, equals=1, where=run = 6 AND pct = .) */
/* @assert row_count(work.sl_result, equals=1, where=run = 7 AND pct = 50) */
