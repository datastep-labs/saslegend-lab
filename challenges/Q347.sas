/* Q347   6 kyu   Backup bids · Running line
   Running line in backup bids

   Find the second largest bid. Equal bids take separate positions. Ignore missing bids. Call this result
   value. Return id and the cumulative sum as balance through that record. Start a new total in each crew.
   Use increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. bid1 bid2 bid3 bid4;
  DATALINES;
1 A 8 8 3 2
2 A 9 6 4 .
3 A 0 1 9 0
4 A 8 9 7 5
5 B 4 5 3 2
6 B 1 . 0 0
7 B 9 . . 6
8 B 4 1 5 2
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
   3 | 15
   4 | 23
   5 | 4
   6 | 4
   7 | 10
   8 | 14
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bid1=4,
   bid2=5, bid3=3. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 23) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 14) */
