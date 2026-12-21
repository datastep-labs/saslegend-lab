/* Q04   8 kyu   Every point counts
   Functions and missing values

   A storm cut the school tournament short. The children want their points counted, including the
   teams still waiting to play their first round.

   Add the three rounds for each id to get points. Ignore missing rounds. Give zero points when all
   three rounds are missing.

   Output work.sl_result   id (number), points (number) */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 14   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=14
   Focus on the examples that summarize several fields in a single observation. Check which values
   participate in each calculation.
   How should the calculation behave if every round is missing? */

/* Prepared inputs */
DATA work.sl_scores;
  INPUT id r1 r2 r3;
  DATALINES;
1 3 4 2
2 . 5 1
3 . . .
4 -2 0 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | points
   1 | 9
   2 | 6
   3 | 0
   4 | -1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_scores?
   If you use a DATA step, stop just after reading the first observation. Watch id, r1,
   r2 as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id points);
  SET work.sl_scores;
  LENGTH points 8;
  CALL MISSING(points);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND points = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND points = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND points = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND points = -1) */
