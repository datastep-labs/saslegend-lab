/* Q1232   5 kyu   When can we open?
   Earliest starts with dependencies

   The stage crew can hang the signs while the electrician finishes the lights. The inspector
   refuses to come until both jobs are done. Mira needs a time she can put on the gate.

   Work.sl_setup lists activities in increasing id order. Each takes hours whole hours. Each nonzero
   a or b is the id of a job that must finish first. Zero means no dependency. Every predecessor
   appears before its successors.
   Work can run in parallel from time 0 with enough crews. Start every activity as soon as possible.
   Return id, start_at and finish for every activity, including the final inspection.

   Output work.sl_result   id (number), start_at (number), finish (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.6. The case and data are original to SASLegend. */

/* Read first   Radhika V. Kulkarni (1991)
   Scheduling with the CPM Procedure
   PDF page 1   https://support.sas.com/resources/papers/proceedings-archive/SUGI91/Sugi-91-118%20Kulkarni.pdf#page=1
   Kulkarni separates activities, the order in which they can happen and the resources they require.
   If one job takes longer than expected, which other jobs will actually have to wait? */

/* Prepared inputs */
DATA work.sl_setup;
  INPUT id job :$8. hours a b;
  DATALINES;
1 Stalls 4 0 0
2 Power 6 0 0
3 Signs 5 1 0
4 Lights 2 1 2
5 Inspect 1 3 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | start_at | finish
   1 | 0 | 4
   2 | 0 | 6
   3 | 4 | 9
   4 | 6 | 8
   5 | 9 | 10
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   When can the lighting team start if the stalls finish at hour 4 and power at hour 6?
   Run the program and open WORK.SL_RESULT in Libraries. The inspection must wait for
   the slower of its two predecessors and takes an hour of its own.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, start_at num, finish num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND start_at = 0 AND finish = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND start_at = 0 AND finish = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND start_at = 4 AND finish = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND start_at = 6 AND finish = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND start_at = 9 AND finish = 10) */
