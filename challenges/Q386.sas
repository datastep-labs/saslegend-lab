/* Q386   6 kyu   Tide changes · Previous record
   Previous record in tide changes

   Measure the absolute change from before to after. Direction is irrelevant. Call this result value. Return
   id and change from the previous value in the same crew, current minus previous. Leave the first change
   in each crew missing. Use increasing id order within each crew.

   Write work.sl_result with id, change.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Joshua M. Horstman (2024)
   Advanced DATA Step Look-Back and Look-Ahead Techniques
   PDF page 2   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-199.pdf#page=2
   A queue advances only when called. Advance it on every record and ignore the previous crew at the
   boundary.
   What must happen to the first change in crew B? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. before after;
  DATALINES;
1 A -4 4
2 A -3 3
3 A 0 -1
4 A 9 1
5 B 3 -1
6 B 1 7
7 B 6 2
8 B 4 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | -2
   3 | -5
   4 | 7
   5 | .
   6 | 2
   7 | -2
   8 | -4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch before=3,
   after=-1. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, change num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = -5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -4) */
