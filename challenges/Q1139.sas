/* Q1139   5 kyu   One line per stage
   DOW loop with a sparse array pivot

   The stage manager has three cue buttons per stage. Two changes arrived late, and the lighting
   desk needs the final assignment for each button.

   The cue list work.sl_cues is sorted by stage. Each cue gives a slot from 1 to 3 and a code. Read
   one stage per DOW loop and place each code into its numbered output field.
   Return stage and cue1 through cue3. Leave unfilled slots blank. If a slot repeats, the final code
   wins, including a blank that cancels a cue.

   Output work.sl_result   stage (text), cue1 (text), cue2 (text), cue3 (text) */

/* Read first   Fuad J. Foty (2012)
   The DOW Loop: A Smarter Approach to Your Existing Code
   PDF page 8   https://support.sas.com/resources/papers/proceedings12/052-2012.pdf#page=8
   Look at how the loop fills selected array positions as it reads a group. Compare those positions
   with the columns in a transposed table.
   Which field tells you an array position when input rows arrive out of slot order? */

/* Prepared inputs */
DATA work.sl_cues;
  INPUT stage :$1. slot code :$3.;
  DATALINES;
A 3 FX
A 1 GO
A 3 END
B 2 UP
B 2 .
C 1 ON
C 2 OFF
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   stage | cue1 | cue2 | cue3
   A | GO | (blank) | END
   B | (blank) | (blank) | (blank)
   C | ON | OFF | (blank)
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which code belongs in cue3 at stage A?
   Pause after a read. Verify that the cancellation leaves stage B present with three
   empty slots.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (stage CHAR(1), cue1 CHAR(3), cue2 CHAR(3), cue3 CHAR(3));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=stage = 'A' AND cue1 = 'GO' AND cue2 = '' AND cue3 = 'END') */
/* @assert row_count(work.sl_result, equals=1, where=stage = 'B' AND cue1 = '' AND cue2 = '' AND cue3 = '') */
/* @assert row_count(work.sl_result, equals=1, where=stage = 'C' AND cue1 = 'ON' AND cue2 = 'OFF' AND cue3 = '') */
