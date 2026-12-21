/* Q1067   6 kyu   The silent combination
   Zero-count combinations with SPARSE

   A new subscription plan has gone quiet in one region. The sales team needs the empty combinations
   on the page to spot where to call.

   Use PROC FREQ to return a full matrix of region and plan from work.sl_plans. Include every
   pairing of the levels observed in the two columns.
   Return region, plan and count. A pairing with no customers must have count zero.

   Output work.sl_result   region (text), plan (text), count (number) */

/* Read first   Chris Moriak (2002)
   The Sparse Option in PROC FREQ: Little Known, Yet Powerful
   PDF page 1   https://saslexicon.org/NESUG/2002/cc003.pdf#page=1
   Find a combination absent from the source records. Check what the SPARSE option places in the
   output for that combination.
   What can an explicit zero tell a downstream report that an absent row cannot? */

/* Prepared inputs */
DATA work.sl_plans;
  INPUT region :$1. plan :$4.;
  DATALINES;
N Pro
N Pro
S Lite
S Pro
W Lite
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   region | plan | count
   N | Lite | 0
   N | Pro | 2
   S | Lite | 1
   S | Pro | 1
   W | Lite | 1
   W | Pro | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many output cells have count zero?
   Run the program and open WORK.SL_RESULT in Libraries. Check the shape of the result
   even when a plan is unpopular in one region.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (region CHAR(1), plan CHAR(4), count num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'N' AND plan = 'Lite' AND count = 0) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'N' AND plan = 'Pro' AND count = 2) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'S' AND plan = 'Lite' AND count = 1) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'S' AND plan = 'Pro' AND count = 1) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'W' AND plan = 'Lite' AND count = 1) */
/* @assert row_count(work.sl_result, equals=1, where=region = 'W' AND plan = 'Pro' AND count = 0) */
