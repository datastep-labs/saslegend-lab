/* Q1024   4 kyu   Two kinds of meter
   %SYSFUNC with VARTYPE and conditional generation

   One meter sends a number while an older one sends padded digits. The supervisor needs both
   readings on a common scale, even when the meter changes.

   Use the descriptor in meter to determine the selected field’s type. For character data, convert
   padded digits to a number and map NA to −1.
   For numeric data, keep recorded values and map missing to −1. Avoid implicit conversions. Return
   id and numeric answer for both calls.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Kathy Hardis Fraeman (2008)
   Get into the Groove with %SYSFUNC: Generalizing SAS Macros with Conditionally Executed Code
   PDF page 3   https://saslexicon.org/NESUG/2008/po06.pdf#page=3
   Follow the sequence from an open table to the type of a named variable. Decide when conversion is
   required before generating the statement.
   Why should only one conversion branch reach the compiler? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id old :$8. current;
  DATALINES;
1 0042 43
2 NA 0
3 0000 .
;
RUN;

DATA work.sl_first work.sl_second;
  LENGTH id answer 8;
  CALL MISSING(id, answer);
  STOP;
RUN;

/* Expected output
   work.sl_first
   id | answer
   1 | 42
   2 | -1
   3 | 0
   work.sl_second
   id | answer
   1 | 43
   2 | 0
   3 | -1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare FIELD and its type across calls. Which conversion does the compiler actually
   see?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO meter(field=, out=);
  /* Your code here */
%MEND meter;

/* Test runner */
%meter(field=old, out=work.sl_first)
%meter(field=current, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 42) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = -1) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 43) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = -1) */
