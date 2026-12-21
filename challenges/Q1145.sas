/* Q1145   3 kyu   Everyone except me
   Leave-one-out statistics with a double DOW

   The debate coach gives each participant a private comparison with the rest of the team. A
   speaker’s own score should have no influence on that benchmark.

   Use two DOW loops on work.sl_crews, sorted by crew. For every member compute the average known
   score among the other members of the same crew.
   Return member, peers (number of other known scores) and peer_avg. A member with a missing score
   may still have peers. If peers is zero, leave peer_avg missing.
   Keep every member and count tied scores as separate contributions.

   Output work.sl_result   member (number), peers (number), peer_avg (number) */

/* Read first   Arthur X. Li (2014)
   Understanding and Applying the Logic of the DOW-Loop
   PDF page 6   https://support.sas.com/resources/papers/proceedings14/1619-2014.pdf#page=6
   Li contrasts a separate merge with a second loop over the same group. Trace where each input
   observation is written.
   Which two parts of an average change when the current member has a known score? */

/* Prepared inputs */
DATA work.sl_crews;
  INPUT crew :$1. member score;
  DATALINES;
A 1 6
A 2 10
A 3 .
B 4 9
B 5 .
C 6 4
C 7 4
C 8 10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   member | peers | peer_avg
   1 | 1 | 10
   2 | 1 | 6
   3 | 2 | 8
   4 | 0 | .
   5 | 1 | 9
   6 | 2 | 7
   7 | 2 | 7
   8 | 2 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many scores are available to member 3 for comparison?
   Pause after a read. Check both members of crew B and both tied scores in crew C.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (member num, peers num, peer_avg num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=member = 1 AND peers = 1 AND peer_avg = 10) */
/* @assert row_count(work.sl_result, equals=1, where=member = 2 AND peers = 1 AND peer_avg = 6) */
/* @assert row_count(work.sl_result, equals=1, where=member = 3 AND peers = 2 AND peer_avg = 8) */
/* @assert row_count(work.sl_result, equals=1, where=member = 4 AND peers = 0 AND peer_avg = .) */
/* @assert row_count(work.sl_result, equals=1, where=member = 5 AND peers = 1 AND peer_avg = 9) */
/* @assert row_count(work.sl_result, equals=1, where=member = 6 AND peers = 2 AND peer_avg = 7) */
/* @assert row_count(work.sl_result, equals=1, where=member = 7 AND peers = 2 AND peer_avg = 7) */
/* @assert row_count(work.sl_result, equals=1, where=member = 8 AND peers = 2 AND peer_avg = 4) */
