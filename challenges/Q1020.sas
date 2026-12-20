/* Q1020   1 kyu   The station reliability audit
   Longitudinal macro capstone with revisions and gaps

   For each station and day keep only the highest revision. For the selected metric return each station’s longest run of consecutive calendar days meeting or exceeding the threshold. A gap, missing reading or low value ends a run. Keep stations with no qualifying days at zero. Both calls must use the same macro. Write one reusable macro. Each call reads work.sl_input and creates its own output with numeric id and answer.
   Choose Test or Attempt in SASLegend. */

/* Read first   Ronald J. Fehd (2014)
   Macro Design Ideas: Theory, Template, Practice
   PDF page 9   https://saslexicon.org/WUSS/2014/2014-93_Final_Paper_PDF.pdf#page=9
   Which intermediate dataset would you inspect to distinguish revision handling from a broken streak? */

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
