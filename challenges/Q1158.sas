/* Q1158   5 kyu   The next stop on the line
   Look-ahead with a guarded direct read

   A passenger display names the stop after the current one. At the terminus it has been advertising
   the first stop on a completely different line.

   The events in work.sl_runs are in line and stop order. Read the current row sequentially and use
   a second SET with POINT= to inspect the following physical observation in the same table.
   Return event and next_event. Leave next_event missing at a line change or the physical end. Use
   NOBS= to check the next position before reading it and keep every event.

   Output work.sl_result   event (number), next_event (number) */

/* Read first   Ben Cochran (2017)
   Tackling Unique Problems by Using TWO SET Statements in ONE DATA Step
   PDF page 6   https://saslexicon.org/MWSUG/2017/MWSUG-2017-BB114.pdf#page=6
   Trace how the current observation supplies the position for another read. Consider a request at
   the end of the file.
   Why must the second read preserve the current line and event fields? */

/* Prepared inputs */
DATA work.sl_runs;
  INPUT line :$1. event;
  DATALINES;
A 18
A 27
A 12
B 8
C 30
C 35
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   event | next_event
   18 | 27
   27 | 12
   12 | .
   8 | .
   30 | 35
   35 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which event follows event 12 on its own line?
   Trace the requested observation number before each direct read. Check the one-stop
   line B and the last row of C. Both lack a next event for different reasons.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (event num, next_event num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=event = 18 AND next_event = 27) */
/* @assert row_count(work.sl_result, equals=1, where=event = 27 AND next_event = 12) */
/* @assert row_count(work.sl_result, equals=1, where=event = 12 AND next_event = .) */
/* @assert row_count(work.sl_result, equals=1, where=event = 8 AND next_event = .) */
/* @assert row_count(work.sl_result, equals=1, where=event = 30 AND next_event = 35) */
/* @assert row_count(work.sl_result, equals=1, where=event = 35 AND next_event = .) */
