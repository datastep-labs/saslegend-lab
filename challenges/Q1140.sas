/* Q1140   4 kyu   The first crossing
   Detecting an event inside a group without ending the read

   An attendant is called when a gate gets crowded. The crowd can disperse again before closing, so
   the gate’s final count tells only half the story.

   Read work.sl_levels in its given order, sorted by gate and tick. Each gate starts with a balance
   of zero. Add each signed change to that balance.
   Use one DOW loop per gate. Remember the first tick when the balance reaches at least 10. Continue
   to the end of the gate even if the balance later falls below 10.
   Return gate, crossed (first qualifying tick or missing) and final_balance.

   Output work.sl_result   gate (text), crossed (number), final_balance (number) */

/* Read first   Paul M. Dorfman (2012)
   Through the DoW-Loop, One Statement at a Time
   PDF page 6   https://saslexicon.org/SESUG/2012/BB-07.pdf#page=6
   Compare the boundary for a BY group with the boundary for a whole input stream. Consider when the
   last record enters the calculation.
   Why would leaving the loop immediately at the first qualifying tick split a group? */

/* Prepared inputs */
DATA work.sl_levels;
  INPUT gate :$1. tick change;
  DATALINES;
A 1 6
A 2 5
A 3 -8
A 4 7
B 1 9
B 2 -1
C 1 10
C 2 -4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   gate | crossed | final_balance
   A | 2 | 10
   B | . | 8
   C | 1 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which tick does gate A remember despite crossing twice?
   Pause after a read. Check gate C, which qualifies immediately and finishes below the
   threshold.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (gate CHAR(1), crossed num, final_balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'A' AND crossed = 2 AND final_balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'B' AND crossed = . AND final_balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'C' AND crossed = 1 AND final_balance = 6) */
