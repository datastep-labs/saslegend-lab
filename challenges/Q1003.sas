/* Q1003   6 kyu   Whose column is it
   Macro code generation and MPRINT

   Two engineers share a calibration sheet. Both need the same adjustment, but each points to a
   different instrument column.

   Complete the double_reading macro body. Its field parameter names a numeric input column.
   Generate a statement that assigns twice that column’s value to answer. Consecutive calls can
   request the same column.

   Id 1 uses %double_reading(field=east)
   Id 2 uses %double_reading(field=west)
   Id 3 uses %double_reading(field=west)

   Output work.sl_result   id (number), answer (number) */

/* Read first   Kevin Russell and Russ Tyndall (2010)
   SAS System Options: The True Heroes of Macro Debugging
   PDF page 8   https://support.sas.com/resources/papers/proceedings10/147-2010.pdf#page=8
   Look at the code printed by MPRINT. Identify the column name that SAS eventually reads after
   macro resolution.
   If you enable MPRINT, which variable name should appear in each generated assignment? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id east west;
  DATALINES;
1 4 7
2 3 0
3 9 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | 8
   2 | 0
   3 | 10
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Watch FIELD change between calls. Is it a column name or a row value?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO double_reading(field=);
  /* Your code here */
%MEND double_reading;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer 8;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %double_reading(field=east)
  END;
  IF id = 2 THEN DO;
    %double_reading(field=west)
  END;
  IF id = 3 THEN DO;
    %double_reading(field=west)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 10) */
