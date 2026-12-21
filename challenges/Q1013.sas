/* Q1013   4 kyu   Night shift switch
   Macro switches and parameter validation

   The night supervisor wants a complete audit file. Operators want a live display of working
   instruments, and both requests arrive at the same program.

   Write one shift macro that accepts either mode in any letter case. In the default LIVE mode keep
   only enabled rows with a known reading.
   In AUDIT mode keep all rows and replace missing readings with substitute. Return id and the
   resulting reading as answer in each output. Preserve zero.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Ronald J. Fehd (2014)
   Macro Design Ideas: Theory, Template, Practice
   PDF page 9   https://saslexicon.org/WUSS/2014/2014-93_Final_Paper_PDF.pdf#page=9
   Read the testing discussion and plan separate cases for each branch. Check that running one mode
   does not change the result of the next mode.
   Which behavior should be safe when a caller leaves off the mode? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id enabled reading;
  DATALINES;
1 1 0
2 0 7
3 1 .
4 1 12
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
   1 | 0
   4 | 12
   work.sl_second
   id | answer
   1 | 0
   2 | 7
   3 | -9
   4 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare MODE and SUBSTITUTE at entry. What does the mixed case argument trigger?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO shift(mode=LIVE, substitute=-1, out=);
  /* Your code here */
%MEND shift;

/* Test runner */
%shift(substitute=9, out=work.sl_first)
%shift(mode=aUdiT, substitute=-9, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=2) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 4 AND answer = 12) */
/* @assert row_count(work.sl_second, equals=4) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 7) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = -9) */
/* @assert row_count(work.sl_second, equals=1, where=id = 4 AND answer = 12) */
