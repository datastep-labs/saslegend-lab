/* Q69   4 kyu   Three beats behind
   Bounded rolling windows

   A sensor panel shows the last three beats of activity. When a reading drops out, the clock keeps
   moving and the panel must move with it.

   Within each sensor, sum the current reading and up to two preceding rows. Input is ordered by
   sensor and beat.
   A missing reading uses a slot but contributes nothing. Return missing if all active slots are
   empty. Start a fresh window for each sensor.

   Output work.sl_result   sensor (text), beat (number), total (number) */

/* Read first   Mark Keintz (2013)
   Arrays Plus Data Step Plus Cramer's Rule = Fast Rolling Regressions
   PDF page 5   https://saslexicon.org/NESUG/2013/117_Final_Paper.pdf#page=5
   An observation leaving a moving window matters just as much as the one entering it. A small
   retained buffer can track both.
   What must leave a rolling window when a new observation arrives? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT sensor :$4. beat reading;
  DATALINES;
A 1 4
A 2 .
A 3 6
A 4 2
A 5 0
B 1 .
B 2 7
B 3 1
B 4 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   sensor | beat | total
   A | 1 | 4
   A | 2 | 4
   A | 3 | 10
   A | 4 | 8
   A | 5 | 8
   B | 1 | .
   B | 2 | 7
   B | 3 | 8
   B | 4 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch sensor,
   beat, reading as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (sensor CHAR(40), beat num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=9) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND beat = 1 AND total = 4) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND beat = 2 AND total = 4) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND beat = 3 AND total = 10) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND beat = 4 AND total = 8) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND beat = 5 AND total = 8) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'B' AND beat = 1 AND MISSING(total)) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'B' AND beat = 2 AND total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'B' AND beat = 3 AND total = 8) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'B' AND beat = 4 AND total = 11) */
