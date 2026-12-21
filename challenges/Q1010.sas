/* Q1010   3 kyu   Read to the right edge
   Macro loops over column metadata

   An extra measurement appeared at the right edge of yesterday’s export. The analyst suspects the
   total still ends at last month’s final column.

   Complete the tail_sum macro body. Count id as column 1. Starting at first, sum all numeric
   columns through the last input column. Derive the last position from metadata.
   Generate the statements that assign answer. Skip missing readings and use zero when none of the
   selected numbers are known.

   Id 1 uses %tail_sum(first=2)
   Id 2 uses %tail_sum(first=3)
   Id 3 uses %tail_sum(first=4)

   Output work.sl_result   id (number), answer (number) */

/* Read first   Louise Hadden (2015)
   Better Metadata Through SAS II: %SYSFUNC, PROC DATASETS, and Dictionary Tables
   PDF page 5   https://saslexicon.org/SUGI_SGF/2015/3458-2015.pdf#page=5
   Use the descriptor to distinguish column positions from column types. Count which fields are
   eligible before generating a calculation.
   Which columns change when a different starting position is passed? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id dawn noon dusk;
  DATALINES;
1 2 3 4
2 9 . 5
3 8 3 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | answer
   1 | 9
   2 | 5
   3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare FIRST with your final loop index on the last call. Does the last column get
   visited?
   This macro writes part of a DATA step. Keep the supplied calls in place and use F4 to
   run the full file.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO tail_sum(data=work.sl_input, first=);
  /* Your code here */
%MEND tail_sum;

/* Test runner */
DATA work.sl_result(KEEP=id answer);
  SET work.sl_input;
  LENGTH answer 8;
  CALL MISSING(answer);
  IF id = 1 THEN DO;
    %tail_sum(first=2)
  END;
  IF id = 2 THEN DO;
    %tail_sum(first=3)
  END;
  IF id = 3 THEN DO;
    %tail_sum(first=4)
  END;
RUN;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND answer = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND answer = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND answer = 0) */
