/* Q1018   2 kyu   Sensor pairs without a partner
   Metadata joins and generated comparisons

   A replacement sensor arrived before its limit column did. The alert service needs to compare
   complete pairs without borrowing a limit from a neighbor.

   In crossings, discover numeric column pairs named vN and limN with the same digit suffix N.
   Ignore unpaired columns and pairs missing either reading.
   For each id count pairs where vN exceeds limN. Include equality when inclusive is 1. Save the
   count as answer for each call. If no pair qualifies, use zero.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Kirk Paul Lafler (2018)
   Introduction to Data-driven Programming Using SAS
   PDF page 11   https://saslexicon.org/WUSS/2018/6_Final_Paper_PDF.pdf#page=11
   Look at how a metadata query drives the next piece of code. Compare the names of candidate
   columns with their actual data types.
   How can two columns be paired even when they are far apart in the descriptor? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id v1 lim2 v9 lim1 v2 lim3;
  DATALINES;
1 3 6 99 3 7 0
2 . 4 10 5 4 0
3 7 . 4 3 8 1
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
   1 | 1
   2 | 0
   3 | 1
   work.sl_second
   id | answer
   1 | 2
   2 | 1
   3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare INCLUSIVE across calls. What happens when a reading exactly equals its limit?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO crossings(inclusive=0, out=);
  /* Your code here */
%MEND crossings;

/* Test runner */
%crossings(inclusive=0, out=work.sl_first)
%crossings(inclusive=1, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 1) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 1) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 2) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 1) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 1) */
