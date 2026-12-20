/* Q15   6 kyu   Average turnaround
   PROC MEANS

   Report the mean hours and number of measured jobs as measured by team. Exclude missing times and omit the overall row.

   Use work.sl_jobs. Create the following output.
   work.sl_result   team, measured, avg_hours
   Choose Test or Attempt in SASLegend. */

/* Prepared inputs */
DATA work.sl_jobs;
  INPUT team :$6. hours;
  DATALINES;
East 2
East .
East 6
West 0
West 8
West 10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   team | measured | avg_hours
   East | 2 | 4
   West | 3 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_jobs?
   If you use a DATA step, stop just after reading the first observation. Watch team,
   hours as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (team CHAR(64), measured num, avg_hours num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'East' AND measured = 2 AND avg_hours = 4) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'West' AND measured = 3 AND avg_hours = 6) */
