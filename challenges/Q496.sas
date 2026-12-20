/* Q496   6 kyu   Days left · Previous record
   Previous record in days left

   Count the days still to come in the same calendar month, excluding the ISO date stamp itself. Call this
   result value. Return id and change from the previous value in the same crew, current minus previous.
   Leave the first change in each crew missing. Use increasing id order within each crew.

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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-12-23
2 A 2023-02-28
3 A 2024-02-23
4 A 2024-06-26
5 B 2025-02-20
6 B 2024-04-29
7 B 2024-02-25
8 B 2024-01-25
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | -8
   3 | 6
   4 | -2
   5 | .
   6 | -7
   7 | 3
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2025-02-20. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = -8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = 2) */
