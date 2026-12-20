/* Q476   6 kyu   Token stacks · Previous record
   Previous record in token stacks

   Repeat the token the indicated number of times with no separators, then measure its length. Zero copies
   produce zero. Call this result value. Return id and change from the previous value in the same crew,
   current minus previous. Leave the first change in each crew missing. Use increasing id order within
   each crew.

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
  INPUT id crew :$2. token :$32. copies;
  DATALINES;
1 A OK 2
2 A AB 4
3 A abc 2
4 A w 1
5 B xy 3
6 B z 0
7 B ABCD 2
8 B flux 1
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
   3 | -2
   4 | -5
   5 | .
   6 | -6
   7 | 8
   8 | -4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch token=xy,
   copies=3. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = -5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -4) */
