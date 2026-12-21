/* Q1165   4 kyu   A table meets itself
   Self-interleaving with IN= and BY

   The finish camera supplies a single file of race results. Each runner wants to know the gap to
   the fastest competitor in that particular heat.

   Work.sl_heats is sorted by heat. In a single SET statement list the same table twice and
   interleave the copies by heat. Use the first copy of each heat to learn its fastest time.
   From the second copy return runner and gap (seconds above the heat’s fastest time). Keep all
   runners, including ties. All times are known.

   Output work.sl_result   runner (number), gap (number) */

/* Read first   Howard L. Schreier (2003)
   Interleaving a Dataset with Itself: How and Why
   PDF page 4   https://saslexicon.org/NESUG/2003/cc002.pdf#page=4
   Trace the first and second copies of each group. Identify when the group statistic is ready and
   when detail rows are written.
   How does the position of a BY statement change the order in which the two copies are read? */

/* Prepared inputs */
DATA work.sl_heats;
  INPUT heat :$1. runner seconds;
  DATALINES;
A 1 12
A 2 9
A 3 9
B 4 17
B 5 21
C 6 14
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   runner | gap
   1 | 3
   2 | 0
   3 | 0
   4 | 0
   5 | 4
   6 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What gap does the first runner have once heat A is complete?
   Pause after a read. Check the B runners against 17 seconds and confirm the output has
   only six rows.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (runner num, gap num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=runner = 1 AND gap = 3) */
/* @assert row_count(work.sl_result, equals=1, where=runner = 2 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=runner = 3 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=runner = 4 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=runner = 5 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=runner = 6 AND gap = 0) */
