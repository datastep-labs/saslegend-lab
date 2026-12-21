/* Q1091   7 kyu   Above the room average
   Scalar subquery in WHERE

   A robotics club has a short list of teams for a second trial. A late score changes the qualifying
   mark. Who still gets invited?

   Use a PROC SQL subquery on work.sl_scores to keep entries strictly above the overall mean of
   known scores.
   Return entry and points. Ignore missing scores when finding the benchmark. Do not hard-code its
   value.

   Output work.sl_result   entry (number), points (number) */

/* Read first   Lei Zhang and Danbo Yi (1998)
   Working with Subquery in the SQL procedure
   PDF page 1   https://saslexicon.org/NESUG/1998/p005.pdf#page=1
   Compare scalar and list results. Count the values returned by the inner request before choosing
   how to compare against it.
   How many values must the inner query supply for a single greater-than comparison? */

/* Prepared inputs */
DATA work.sl_scores;
  INPUT entry points;
  DATALINES;
1 4
2 6
3 8
4 .
5 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   entry | points
   3 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What benchmark should every entry face?
   Run the program and open WORK.SL_RESULT in Libraries. Check that two entries equal to
   the benchmark do not slip through.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (entry num, points num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=entry = 3 AND points = 8) */
