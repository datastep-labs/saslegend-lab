/* Q1108   6 kyu   The average of completed jobs
   Missing contributions to a conditional mean

   Several repairs are still on the bench. The service desk needs a turnaround estimate based on
   work it has actually handed back.

   Use PROC SQL to find the mean duration of completed jobs per team in work.sl_jobs. A completed
   job has done equal to 1. Ignore unknown durations.
   Return team and avg_mins. Keep every team, leaving its mean missing when it has no usable
   completed job.

   Output work.sl_result   team (text), avg_mins (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 11   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=11
   Inspect the explicit missing-value branch before the indicator is calculated. Ask whether an
   unknown value belongs in the comparison.
   Which value can you contribute when a row must stay in the group but should not enter the mean? */

/* Prepared inputs */
DATA work.sl_jobs;
  INPUT team :$1. done mins;
  DATALINES;
A 1 4
A 0 8
A 1 10
B 0 3
B 1 .
C 1 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   team | avg_mins
   A | 7
   B | .
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the mean for B?
   Run the program and open WORK.SL_RESULT in Libraries. Check separately for a real
   zero duration and for no measured completed jobs.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (team CHAR(1), avg_mins num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'A' AND avg_mins = 7) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'B' AND avg_mins = .) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'C' AND avg_mins = 0) */
