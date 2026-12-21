/* Q1020   1 kyu   The station reliability audit
   Longitudinal macro capstone with revisions and gaps

   The station manager has to defend a reliability award. A corrected reading and a gap in the
   calendar may have split the winning streak.

   Write one audit macro for both metrics. For each station id and day, use only the highest rev,
   including revisions with a missing reading.
   Find the longest run of consecutive calendar days on which the selected metric meets or exceeds
   threshold. A gap, missing reading or low value ends the run.
   Return each station’s best length as answer in the named table. Keep stations with no qualifying
   days at zero.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Ronald J. Fehd (2014)
   Macro Design Ideas: Theory, Template, Practice
   PDF page 9   https://saslexicon.org/WUSS/2014/2014-93_Final_Paper_PDF.pdf#page=9
   Read the testing discussion and plan separate cases for each branch. Check that running one mode
   does not change the result of the next mode.
   Which intermediate dataset would you inspect to distinguish revision handling from a broken
   streak? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id day rev power flow;
  DATALINES;
1 3 1 9 2
2 4 1 7 5
1 1 1 8 4
1 2 2 . 5
1 2 1 9 0
1 4 1 8 .
2 1 1 8 5
2 3 1 8 4
2 4 2 8 4
3 2 1 1 .
2 5 1 8 3
3 3 1 . 3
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
   1 | 2
   2 | 3
   3 | 0
   work.sl_second
   id | answer
   1 | 2
   2 | 2
   3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Check METRIC and THRESHOLD before the second audit. Which column is about to be read?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO audit(metric=, threshold=, out=);
  /* Your code here */
%MEND audit;

/* Test runner */
%audit(metric=power, threshold=8, out=work.sl_first)
%audit(metric=flow, threshold=4, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = 2) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = 0) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 2) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 2) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = 0) */
