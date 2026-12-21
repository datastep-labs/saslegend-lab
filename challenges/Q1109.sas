/* Q1109   5 kyu   Each row against its lane
   SAS SQL remerge of group statistics

   One lane at the test track has a headwind. Engineers want to compare each run with the other
   results recorded under the same conditions.

   Use PROC SQL to compare each run in work.sl_speed with its own lane’s mean speed. Keep every run,
   including ties.
   Return run, lane_mean and gap. The gap is the individual speed minus its lane mean. All speeds
   are known.

   Output work.sl_result   run (number), lane_mean (number), gap (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Notice what happens when the SELECT list keeps detail fields alongside a group statistic. Read
   the corresponding remerge note.
   Why does a group statistic need to appear on several detail records? */

/* Prepared inputs */
DATA work.sl_speed;
  INPUT run lane :$1. speed;
  DATALINES;
1 A 8
2 B 7
3 A 12
4 B 7
5 C 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   run | lane_mean | gap
   1 | 10 | -2
   2 | 7 | 0
   3 | 10 | 2
   4 | 7 | 0
   5 | 4 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the gap for run 1?
   Run the program and open WORK.SL_RESULT in Libraries. The gaps must sum to zero
   inside every lane. Keep one result per input run.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (run num, lane_mean num, gap num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=run = 1 AND lane_mean = 10 AND gap = -2) */
/* @assert row_count(work.sl_result, equals=1, where=run = 2 AND lane_mean = 7 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=run = 3 AND lane_mean = 10 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=run = 4 AND lane_mean = 7 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=run = 5 AND lane_mean = 4 AND gap = 0) */
