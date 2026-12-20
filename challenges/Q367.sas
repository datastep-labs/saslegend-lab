/* Q367   6 kyu   Spare tiles · Running line
   Running line in spare tiles

   After filling complete rows of the given width, count the remaining tiles. Call this result value. Return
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
  INPUT id crew :$2. tiles width;
  DATALINES;
1 A 16 10
2 A 8 9
3 A 20 7
4 A 14 10
5 B 12 4
6 B 24 5
7 B 17 9
8 B 9 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 6
   2 | 14
   3 | 20
   4 | 24
   5 | 0
   6 | 4
   7 | 12
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch tiles=12,
   width=4. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 24) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 13) */
