/* Q841   5 kyu   Score recovery · Local targets
   Local targets in score recovery

   Take the first known score in priority order final, retry, original. A zero is known. Fall back to zero.
   Call this result value. Match each record to its own crew in work.sl_rules. Return id and shortfall,
   the extra amount needed to reach target. Use zero for records already at or above target.

   Write work.sl_result with id, shortfall.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Arthur L. Carpenter (2015)
   DATA Step Merging Techniques: From Basic to Innovative
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.087.at.pdf#page=2
   A sorted many-to-one merge carries a single rule through every detail row with the same key.
   Should excess above a target produce a negative shortfall? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. final retry original;
  DATALINES;
1 A 6 1 .
2 A . 6 9
3 A . . .
4 A . . 8
5 B 4 . 7
6 B 8 . .
7 B 0 4 5
8 B . 4 8
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 6
B 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | shortfall
   1 | 0
   2 | 0
   3 | 6
   4 | 0
   5 | 3
   6 | 0
   7 | 7
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch final=4,
   retry=., original=7. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, shortfall num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 3) */
