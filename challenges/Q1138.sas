/* Q1138   5 kyu   A gap closes the run
   Value-based DOW boundaries and END=

   A receiver clicks every time it loses the transmission. The technician wants a record of each
   uninterrupted burst, including one still playing when the tape ends.

   In work.sl_pulses a missing signal separates runs of known signals. A run can also finish at the
   end of the input. Read in input order with SET inside a DOW loop.
   For every nonempty run return first_tick (tick of its first reading), readings and total. Skip
   consecutive separators. A zero is a reading.

   Output work.sl_result   first_tick (number), readings (number), total (number) */

/* Read first   Paul M. Dorfman (2010)
   HOW to DOW
   PDF page 5   https://saslexicon.org/NESUG/2010/hw03.pdf#page=5
   Dorfman uses a missing observation to break a run. Trace the separate case where the input ends
   without a separator.
   Which boundary finishes the last run if no missing row follows it? */

/* Prepared inputs */
DATA work.sl_pulses;
  INPUT tick signal;
  DATALINES;
1 .
2 3
3 0
4 .
5 .
6 7
7 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   first_tick | readings | total
   2 | 2 | 3
   6 | 2 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What ends the run that begins at tick 6?
   Pause after a read. Check that adjacent separators add no empty runs and the last
   known reading is included.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (first_tick num, readings num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=first_tick = 2 AND readings = 2 AND total = 3) */
/* @assert row_count(work.sl_result, equals=1, where=first_tick = 6 AND readings = 2 AND total = 12) */
