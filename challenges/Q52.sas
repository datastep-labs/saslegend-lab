/* Q52   7 kyu   One more credit
   Modular arithmetic

   A circular dial has 12 slots numbered 0 through 11. Move from slot by signed steps. Return the landing slot even after multiple backwards turns.

   Use work.sl_dial. Create the following output.
   work.sl_result   id, landing
   Choose Test or Attempt in SASLegend. */

/* Prepared inputs */
DATA work.sl_dial;
  INPUT id slot steps;
  DATALINES;
1 0 -1
2 10 5
3 2 -26
4 3 -8
5 11 25
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | landing
   1 | 11
   2 | 3
   3 | 0
   4 | 7
   5 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_dial?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   slot, steps as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_dial;
  LENGTH landing 8;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND landing = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND landing = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND landing = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND landing = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND landing = 0) */
