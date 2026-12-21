/* Q1137   6 kyu   A fair sound check
   Counting known values inside a DOW loop

   A visiting band says one stage had a poor sound check. The venue needs to separate failed
   measurements from occasions when nobody tried.

   Use a single DOW loop on work.sl_audio, sorted by stage. Some readings failed. Count both the
   attempts and the known readings for each stage.
   Return stage, attempts, usable and avg_level. Average only the known values, including zero.
   Leave avg_level missing when no reading is usable.

   Output work.sl_result   stage (text), attempts (number), usable (number), avg_level (number) */

/* Read first   Paul M. Dorfman (2010)
   HOW to DOW
   PDF page 8   https://saslexicon.org/NESUG/2010/hw03.pdf#page=8
   Follow the group counter at the end of one loop and the start of the next. Compare that counter
   with the accumulated value.
   Which count belongs in the denominator of the average? */

/* Prepared inputs */
DATA work.sl_audio;
  INPUT stage :$1. level;
  DATALINES;
A 6
A .
A 0
B .
B .
C 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   stage | attempts | usable | avg_level
   A | 3 | 2 | 3
   B | 2 | 0 | .
   C | 1 | 1 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What is the average level at stage A?
   Pause after a read. Check that the empty group produces a row without a division-by-
   zero note.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (stage CHAR(1), attempts num, usable num, avg_level num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=stage = 'A' AND attempts = 3 AND usable = 2 AND avg_level = 3) */
/* @assert row_count(work.sl_result, equals=1, where=stage = 'B' AND attempts = 2 AND usable = 0 AND avg_level = .) */
/* @assert row_count(work.sl_result, equals=1, where=stage = 'C' AND attempts = 1 AND usable = 1 AND avg_level = 12) */
