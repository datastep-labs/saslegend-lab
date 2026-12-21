/* Q1150   4 kyu   Next departure on this line
   Look-ahead with two SET statements and FIRSTOBS=

   The station display promises the wait until another departure on the same line. At the end of the
   timetable it sometimes points travelers to a different train.

   Work.sl_depart is sorted by line and minute. Use two sequential SET statements reading this
   table. Start the second one row ahead to see the next departure.
   Return trip and wait, the next minute minus the current minute on the same line. Keep
   simultaneous departures with wait zero. Last departures on a line have missing wait.
   Include every trip, even the final observation of the table.

   Output work.sl_result   trip (number), wait (number) */

/* Read first   Joshua M. Horstman (2024)
   Advanced DATA Step Look-Back and Look-Ahead Techniques
   PDF page 3   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-199.pdf#page=3
   Compare the positions of two readers when the second starts one record ahead. Look at the
   safeguard for the final observation.
   What happens to the last output row if the reader ahead tries to move past the end? */

/* Prepared inputs */
DATA work.sl_depart;
  INPUT line :$1. trip minute;
  DATALINES;
A 61 5
A 65 10
A 63 10
B 12 3
B 18 11
C 19 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   trip | wait
   61 | 5
   65 | 0
   63 | .
   12 | 8
   18 | .
   19 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What wait belongs to trip 63?
   Pause after a read. Count six output rows and check that all three line endings have
   missing waits.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (trip num, wait num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 61 AND wait = 5) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 65 AND wait = 0) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 63 AND wait = .) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 12 AND wait = 8) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 18 AND wait = .) */
/* @assert row_count(work.sl_result, equals=1, where=trip = 19 AND wait = .) */
