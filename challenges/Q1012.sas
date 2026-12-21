/* Q1012   4 kyu   The missing benchmark
   SQL INTO and an empty selection

   A judge withdrew the benchmark entry minutes before scoring. The second score sheet must use the
   agreed fallback instead of borrowing the first sheet’s benchmark.

   Complete delta for both calls. Find the score at the requested benchmark id. When the id is
   absent use fallback instead.
   Return every id and its own score minus the selected reference as answer. Keep each call’s result
   in its own output.

   Output work.sl_first   id (number), answer (number)
   Output work.sl_second   id (number), answer (number) */

/* Read first   Shane Rosanbalm (2015)
   The %LetPut Macro, and Other Proactive Macro Debugging Techniques
   PDF page 2   https://saslexicon.org/SESUG/2015/CC-121.pdf#page=2
   Identify a useful point to inspect a macro variable. Check its value before and after a lookup
   that returns no rows.
   What value should survive if the lookup finds no observations? */

/* Prepared inputs */
DATA work.sl_input;
  INPUT id score;
  DATALINES;
1 8
2 13
3 5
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
   1 | -5
   2 | 0
   3 | -8
   work.sl_second
   id | answer
   1 | 1
   2 | 6
   3 | -2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   What survives an empty lookup?
   Debug the call with benchmark=99. Break on the first statement after the lookup.
   Compare the local reference value with FALLBACK before generating the output.
*/
/* Your program */
%MACRO delta(benchmark=, fallback=0, out=);
  /* Your code here */
%MEND delta;

/* Test runner */
%delta(benchmark=2, out=work.sl_first)
%delta(benchmark=99, fallback=7, out=work.sl_second)

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_first, equals=3) */
/* @assert row_count(work.sl_first, equals=1, where=id = 1 AND answer = -5) */
/* @assert row_count(work.sl_first, equals=1, where=id = 2 AND answer = 0) */
/* @assert row_count(work.sl_first, equals=1, where=id = 3 AND answer = -8) */
/* @assert row_count(work.sl_second, equals=3) */
/* @assert row_count(work.sl_second, equals=1, where=id = 1 AND answer = 1) */
/* @assert row_count(work.sl_second, equals=1, where=id = 2 AND answer = 6) */
/* @assert row_count(work.sl_second, equals=1, where=id = 3 AND answer = -2) */
