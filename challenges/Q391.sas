/* Q391   6 kyu   Return policy · Previous record
   Previous record in return policy

   Count days beyond the grace period. Early returns incur zero days. Call this result value. Return id and
   change from the previous value in the same crew, current minus previous. Leave the first change in each
   crew missing. Use increasing id order within each crew.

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
  INPUT id crew :$2. days grace;
  DATALINES;
1 A 10 2
2 A 9 3
3 A 1 0
4 A 7 3
5 B 8 2
6 B 1 3
7 B 9 5
8 B 12 4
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
   4 | 3
   5 | .
   6 | -6
   7 | 4
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch days=8,
   grace=2. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = 4) */
