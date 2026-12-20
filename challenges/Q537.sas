/* Q537   6 kyu   Signal quorum · Running line
   Running line in signal quorum

   Count receivers whose reading meets or exceeds the positive limit. Ignore missing readings. Call this
   result value. Return id and the cumulative sum as balance through that record. Start a new total in
   each crew. Use increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A 9 9 9 7
2 A 4 . 6 5
3 A . 1 5 5
4 A 9 8 7 7
5 B 4 . 9 4
6 B 3 3 3 3
7 B 5 6 7 6
8 B 1 1 1 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 3
   2 | 4
   3 | 5
   4 | 8
   5 | 2
   6 | 5
   7 | 7
   8 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch r1=4, r2=.,
   r3=9. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 7) */
