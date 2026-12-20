/* Q532   5 kyu   Courier overlap · Running line
   Running line in courier overlap

   Find the number of whole days shared by closed intervals a1 through a2 and b1 through b2. Endpoints count.
   Call this result value. Return id and the cumulative sum as balance through that record. Start a new
   total in each crew. Use increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 1 9 2 9
2 A 1 8 3 9
3 A 3 6 1 7
4 A 2 10 5 8
5 B 1 3 4 8
6 B 4 11 2 9
7 B 1 6 1 8
8 B 2 4 4 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 8
   2 | 14
   3 | 18
   4 | 22
   5 | 0
   6 | 6
   7 | 12
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch a1=1, a2=3,
   b1=4. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 22) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 13) */
