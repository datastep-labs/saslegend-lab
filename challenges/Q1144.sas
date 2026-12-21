/* Q1144   4 kyu   How many stops remain?
   Counted second pass after a DOW loop

   A bus company is replacing its onboard announcements. Riders want to hear how many stops remain
   after this one, right down to the terminus.

   Work.sl_stops is grouped by route in travel order. Use a DOW loop to count the stops on each
   route, then a second SET inside a counted loop to read exactly that many rows.
   Return stop_id, position from 1 and remaining, the number of later stops on the same route. A
   single stop has position 1 and zero remaining.

   Output work.sl_result   stop_id (number), position (number), remaining (number) */

/* Read first   Paul M. Dorfman and Lessia S. Shajenko (2011)
   In Lockstep with the DoW-Loop
   PDF page 13   https://saslexicon.org/SESUG/2011/SS01.Dorfman.pdf#page=13
   Study the second pass that uses the count from the first loop. Ask what keeps the two readers
   synchronized.
   What fact from the first pass can bound the second loop without another LAST. condition? */

/* Prepared inputs */
DATA work.sl_stops;
  INPUT route :$1. stop_id;
  DATALINES;
A 31
A 14
A 62
B 90
C 12
C 18
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   stop_id | position | remaining
   31 | 1 | 2
   14 | 2 | 1
   62 | 3 | 0
   90 | 1 | 0
   12 | 1 | 1
   18 | 2 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many later stops follow stop 14 on route A?
   Pause after a read. Check that each final stop reports zero even when its identifier
   is small.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (stop_id num, position num, remaining num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=stop_id = 31 AND position = 1 AND remaining = 2) */
/* @assert row_count(work.sl_result, equals=1, where=stop_id = 14 AND position = 2 AND remaining = 1) */
/* @assert row_count(work.sl_result, equals=1, where=stop_id = 62 AND position = 3 AND remaining = 0) */
/* @assert row_count(work.sl_result, equals=1, where=stop_id = 90 AND position = 1 AND remaining = 0) */
/* @assert row_count(work.sl_result, equals=1, where=stop_id = 12 AND position = 1 AND remaining = 1) */
/* @assert row_count(work.sl_result, equals=1, where=stop_id = 18 AND position = 2 AND remaining = 0) */
