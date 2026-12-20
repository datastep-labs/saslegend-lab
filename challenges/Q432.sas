/* Q432   6 kyu   Route depth · Running line
   Running line in route depth

   Count nonempty path components separated by slashes. Ignore leading, trailing and repeated slashes. Call
   this result value. Return id and the cumulative sum as balance through that record. Start a new total
   in each crew. Use increasing id order within each crew.

   Write work.sl_result with id, balance.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   A sum statement carries state. Reset before adding the first observation of each group.
   Does the first row have a zero balance or its own value? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A a/b/c
2 A /a/
3 A /x/y
4 A ///
5 B d//q/
6 B x/y//z
7 B m/n/o/p
8 B /a/b/c/d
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
   3 | 6
   4 | 6
   5 | 2
   6 | 5
   7 | 9
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch route=d//q/.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 13) */
