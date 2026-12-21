/* Q1016   3 kyu   Queue the dispatches
   CALL EXECUTE and the DATA step boundary

   A dispatcher sends one instruction for every enabled delivery. An empty van still needs a
   dispatch slip so the gate can record its departure.

   Complete dispatches with CALL EXECUTE. Queue one row for each enabled dispatch, including one
   with zero units.
   Calculate answer as units times multiplier plus fee. Write id and answer to a fresh destination
   on every call.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Dylan L. Holt and Wilhelmina Ross (2016)
   Divide & Conquer: Simple Sub-Data Sets Creation with Call Execute
   PDF page 5   https://saslexicon.org/SESUG/2016/BB-165_Final_PDF.pdf#page=5
   Trace one input row into a separate piece of generated work. Check which values need to be fixed
   before the queued code executes.
   When do statements queued by a running DATA step actually execute? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id enabled units fee;
  DATALINES;
1 1 4 2
2 0 7 9
3 1 0 5
4 1 3 0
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
   1 | 10
   3 | 5
   4 | 6
   work.sl_second
   id | answer
   1 | 22
   3 | 5
   4 | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Watch MULTIPLIER before queuing the code. When does its value become part of the
   statement?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO dispatches(multiplier=, out=);
  /* Your code here */
%MEND dispatches;

/* Test runner */
%dispatches(multiplier=2, out=work.sl_first)
%dispatches(multiplier=5, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 10) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 5) */
/* @assert row_count(work.sl_first, equals=1, where=id = 4 AND answer = 6) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 22) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 5) */
/* @assert row_count(work.sl_second, equals=1, where=id = 4 AND answer = 15) */
