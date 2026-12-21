/* Q1068   6 kyu   Within a queue
   Conditional row percentages with OUTPCT

   One service queue is twice as busy as another. The manager wants to compare how a typical request
   in each queue ends.

   Use PROC FREQ to compare outcomes inside each queue in work.sl_reply. Within a queue, the outcome
   percentages must add to 100.
   Return queue, outcome, count and row_pct. Keep both outcomes for both queues.

   Output work.sl_result   queue (text), outcome (text), count (number), row_pct (number) */

/* Read first   Adeline Wilcox (1993)
   Three-Way Crosstabulation with PROC FREQ and the OUTPCT Option
   PDF page 1   https://saslexicon.org/NESUG/1993/NESUG93036a.pdf#page=1
   Follow OUTPCT from the request into the stored results. Trace the denominators of the cell, row
   and column percentages separately.
   Should one queue’s size change the percentages inside the other queue? */

/* Prepared inputs */
DATA work.sl_reply;
  INPUT queue :$1. outcome :$1.;
  DATALINES;
A Y
A Y
A Y
A N
B N
B Y
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   queue | outcome | count | row_pct
   A | Y | 3 | 75
   A | N | 1 | 25
   B | N | 1 | 50
   B | Y | 1 | 50
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which percentage describes Y inside A?
   Run the program and open WORK.SL_RESULT in Libraries. Each queue should have its own
   100 percent total regardless of its size.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (queue CHAR(1), outcome CHAR(1), count num, row_pct num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'A' AND outcome = 'Y' AND count = 3 AND row_pct = 75) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'A' AND outcome = 'N' AND count = 1 AND row_pct = 25) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'B' AND outcome = 'N' AND count = 1 AND row_pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'B' AND outcome = 'Y' AND count = 1 AND row_pct = 50) */
