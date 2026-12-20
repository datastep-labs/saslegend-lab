/* Q326   6 kyu   Radio towers · Previous record
   Previous record in radio towers

   Count how many of the four receivers reported a numeric signal, including zero. Call this result value.
   Return id and change from the previous value in the same crew, current minus previous. Leave the first
   change in each crew missing. Use increasing id order within each crew.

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
  INPUT id crew :$2. north east south west;
  DATALINES;
1 A 1 3 . .
2 A 1 . . .
3 A 1 . 2 3
4 A 2 3 4 5
5 B . . . .
6 B 0 . 2 .
7 B 1 1 1 1
8 B . 1 0 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | -1
   3 | 2
   4 | 1
   5 | .
   6 | 2
   7 | 2
   8 | -1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch north=.,
   east=., south=.. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = -1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -1) */
