/* Q31   5 kyu   Above the cutoff
   SQL INTO and scope

   Build the report using the latest cutoff by version. Keep scores equal to or above it.

   Fill in the macro body. The calls are supplied below.
   work.sl_result   id, score
   Choose Test or Attempt in SASLegend. */

/* Read first   Arthur L. Carpenter (2017)
   Five Ways to Create Macro Variables: A Short Introduction to the Macro Language
   PDF page 6   https://support.sas.com/resources/papers/proceedings17/1516-2017.pdf#page=6
   Which row should supply the scalar value? */

/* Prepared inputs */
DATA work.sl_limits;
  INPUT version cutoff;
  DATALINES;
1 90
2 80
;
RUN;

DATA work.sl_attempts;
  INPUT id score;
  DATALINES;
1 79
2 80
3 89
4 95
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | score
   2 | 80
   3 | 89
   4 | 95
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Inspect the threshold after the lookup. Which observation supplied it?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO qualify();
  /* Your code here */
%MEND qualify;

/* Test runner */
%qualify()

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, score num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND score = 80) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND score = 89) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND score = 95) */
