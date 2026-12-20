/* Q526   6 kyu   Port windows · Previous record
   Previous record in port windows

   Count operating days in the inclusive interval lo through hi. A reversed interval covers zero days. Call
   this result value. Return id and change from the previous value in the same crew, current minus
   previous. Leave the first change in each crew missing. Use increasing id order within each crew.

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
  INPUT id crew :$2. lo hi;
  DATALINES;
1 A 8 2
2 A 7 10
3 A 1 8
4 A 6 9
5 B 2 9
6 B 3 8
7 B 1 6
8 B 6 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | 4
   3 | 4
   4 | -4
   5 | .
   6 | -2
   7 | 0
   8 | -5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch lo=2, hi=9.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = -4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -5) */
