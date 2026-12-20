/* Q387   6 kyu   Tide changes · Running line
   Running line in tide changes

   Measure the absolute change from before to after. Direction is irrelevant. Call this result value. Return
   id and the cumulative sum as balance through that record. Start a new total in each crew. Use
   increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. before after;
  DATALINES;
1 A 3 -1
2 A 9 1
3 A 0 -1
4 A 4 4
5 B -4 4
6 B 6 2
7 B -3 3
8 B 1 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 4
   2 | 12
   3 | 13
   4 | 13
   5 | 8
   6 | 12
   7 | 18
   8 | 24
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch before=-4,
   after=4. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 24) */
