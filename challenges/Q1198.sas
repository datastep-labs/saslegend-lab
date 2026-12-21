/* Q1198   5 kyu   A ratio of totals
   PROC REPORT compute blocks and analysis statistics

   One branch tests a single part at a time and another works in large batches. The quality lead
   needs to give every part the same weight.

   Use PROC REPORT with a computed numeric column to calculate each branch’s yield from
   work.sl_parts. Divide the total good parts by the total inspected parts in that branch and
   multiply by 100.
   Return branch and pct only. Leave pct missing when the branch inspected no parts. Compute the
   ratio of totals rather than averaging row percentages.

   Output work.sl_result   branch (text), pct (number) */

/* Read first   Arthur L. Carpenter (2008)
   PROC REPORT: Compute Block Basics - Part I Tutorial
   PDF page 6   https://saslexicon.org/WUSS/2008/2008-00520-tut-tut01.pdf#page=6
   Carpenter explains how to refer to report items in a compute block. Compare a variable name with
   the statistic calculated for that variable.
   Which summarized report items must already be available when the computed column runs? */

/* Prepared inputs */
DATA work.sl_parts;
  INPUT branch :$1. good inspected;
  DATALINES;
A 1 1
A 1 3
B 0 0
C 3 4
C 3 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   branch | pct
   A | 50
   B | .
   C | 75
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the yield at branch A?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the empty
   denominator remains missing and the smaller batch does not get extra weight.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (branch CHAR(1), pct num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'A' AND pct = 50) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'B' AND pct = .) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'C' AND pct = 75) */
