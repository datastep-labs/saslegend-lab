/* Q1017   3 kyu   The last open window
   Parameterized snapshot dates and ties

   A venue asks what was still available when booking closed. Later withdrawals and conflicting
   revisions make today’s list a poor answer.

   In the snapshot macro, consider only rows from work.sl_input on or before cutoff for each id.
   Take the latest eligible day and then the highest revision on that day.
   A missing amount on that winning row withdraws the id. Otherwise return id and the amount as
   answer. Create separate outputs for both calls.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Bill Parman (2013)
   Report Dates: %Sysfunc vs. Data _Null_
   PDF page 3   https://saslexicon.org/SESUG/2013/CC-05.pdf#page=3
   Trace a date from macro text to a numeric comparison. Here the cutoff is already a day number, so
   consider what each macro call contributes to the filter.
   Which boundary should include the cutoff and which revision wins a tie? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id day revision amount;
  DATALINES;
1 4 2 .
2 2 1 7
1 1 1 6
2 5 1 0
1 4 1 9
3 5 1 8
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
   1 | 6
   2 | 7
   work.sl_second
   id | answer
   2 | 0
   3 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Watch CUTOFF at the second call. Which revisions are visible by that point?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO snapshot(cutoff=, out=);
  /* Your code here */
%MEND snapshot;

/* Test runner */
%snapshot(cutoff=3, out=work.sl_first)
%snapshot(cutoff=5, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=2) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 6) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 7) */
/* @assert row_count(work.sl_second, equals=2) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 8) */
