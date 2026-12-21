/* Q1162   6 kyu   Two scans behind
   LAG2 queues and the start of each group

   A tunnel scanner alternates between two light sources. To see the same lamp twice, a technician
   has to look back past the intervening scan.

   Read work.sl_scans in its existing order, grouped by tunnel. Use LAG2 to compare the current
   value with the one exactly two observations earlier within that tunnel.
   Return scan and delta (current minus earlier). Leave delta missing for each tunnel’s first two
   observations and when either value is unknown. A missing row still consumes a position.

   Output work.sl_result   scan (number), delta (number) */

/* Read first   Andrew Hummel (2011)
   LAG Function Combined with Conditional Functions: Useful for Identifying Differences in Like Data
   PDF page 6   https://support.sas.com/resources/papers/proceedings11/226-2011.pdf#page=6
   Hummel looks farther back than the preceding record. Track the distance separately from the
   conditions for accepting a comparison.
   How often must the queue advance if missing observations count toward the distance? */

/* Prepared inputs */
DATA work.sl_scans;
  INPUT tunnel :$1. scan value;
  DATALINES;
A 1 4
A 2 .
A 3 9
A 4 11
B 5 5
B 6 8
B 7 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   scan | delta
   1 | .
   2 | .
   3 | 5
   4 | .
   5 | .
   6 | .
   7 | -2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Why does scan 4 have a missing difference?
   Pause after a read. Inspect scans 5 and 6. Neither may compare with the previous
   tunnel.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (scan num, delta num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 1 AND delta = .) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 2 AND delta = .) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 3 AND delta = 5) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 4 AND delta = .) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 5 AND delta = .) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 6 AND delta = .) */
/* @assert row_count(work.sl_result, equals=1, where=scan = 7 AND delta = -2) */
