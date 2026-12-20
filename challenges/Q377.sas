/* Q377   6 kyu   Loaded pallets · Running line
   Running line in loaded pallets

   Compute the percent filled. Round to the nearest whole percent, with halves rounded up. Capacity is
   positive. Call this result value. Return id and the cumulative sum as balance through that record.
   Start a new total in each crew. Use increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. used capacity;
  DATALINES;
1 A 2 5
2 A 0 8
3 A 6 10
4 A 4 5
5 B 3 5
6 B 8 10
7 B 4 10
8 B 1 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 40
   2 | 40
   3 | 100
   4 | 180
   5 | 60
   6 | 140
   7 | 180
   8 | 193
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch used=3,
   capacity=5. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 100) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 180) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 140) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 180) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 193) */
