/* Q1194   5 kyu   A tolerance in millimeters
   Absolute comparison criteria

   A machinist can remake a part at a cost. Replacing pieces that are still within the agreed
   tolerance would waste a whole shift.

   The reference work.sl_design and measured work.sl_built contain the same sorted parts. Use PROC
   COMPARE with an absolute tolerance of 0.5 millimeters on width.
   Return part and measured width only for differences strictly greater than 0.5 in magnitude. A
   smaller or equal difference is acceptable. The tolerance does not depend on the size of the part.

   Output work.sl_result   part (number), width (number) */

/* Read first   Christianna S. Williams (2010)
   PROC COMPARE - Worth Another Look!
   PDF page 19   https://saslexicon.org/NESUG/2010/ff12.pdf#page=19
   Inspect the comparison method and criterion together. Williams uses a percentage example. Decide
   how an absolute tolerance differs.
   Would a percentage tolerance apply the same allowed distance to a small and a large part? */

/* Prepared inputs */
DATA work.sl_design;
  INPUT part width;
  DATALINES;
1 4
2 120
3 18
4 7
5 40
;
RUN;

DATA work.sl_built;
  INPUT part width;
  DATALINES;
1 4.25
2 121
3 17.25
4 7.5
5 40
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   part | width
   2 | 121
   3 | 17.25
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Why does part 2 fail despite its small relative change?
   Run the program and open WORK.SL_RESULT in Libraries. Check that a change exactly at
   the permitted half millimeter is accepted.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (part num, width num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=part = 2 AND width = 121) */
/* @assert row_count(work.sl_result, equals=1, where=part = 3 AND width = 17.25) */
