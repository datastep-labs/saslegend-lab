/* Q32   4 kyu   From rows to names
   CALL SYMPUTX and indirection

   Load zone names by numeric slot into local macro variables. Generate one output row per slot in slot order.

   Fill in the macro body. The calls are supplied below.
   work.sl_result   slot, zone
   Choose Test or Attempt in SASLegend. */

/* Read first   Joshua M. Horstman (2020)
   Using SAS Macro Variable Lists to Create Dynamic Data-Driven Programs
   PDF page 5   https://support.sas.com/resources/papers/proceedings20/4679-2020.pdf#page=5
   What gives each macro variable its identity? */

/* Prepared inputs */
DATA work.sl_zones;
  INPUT slot zone :$8.;
  DATALINES;
3 East
1 North
2 South
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   slot | zone
   1 | North
   2 | South
   3 | East
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Look at the numbered variables after loading the rows. Which slot owns North?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO arrange();
  /* Your code here */
%MEND arrange;

/* Test runner */
%arrange()

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (slot num, zone CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=slot = 1 AND zone = 'North') */
/* @assert row_count(work.sl_result, equals=1, where=slot = 2 AND zone = 'South') */
/* @assert row_count(work.sl_result, equals=1, where=slot = 3 AND zone = 'East') */
