/* Q427   6 kyu   Street signs · Running line
   Running line in street signs

   Count English letters, ignoring digits and punctuation. All signs use ASCII. Call this result value.
   Return id and the cumulative sum as balance through that record. Start a new total in each crew. Use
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
  INPUT id crew :$2. sign :$32.;
  DATALINES;
1 A abcd-EFGH
2 A 123
3 A STOP!
4 A abcDEF
5 B ABcdEFgh
6 B AB12cd
7 B X-7
8 B ZZ-ABCD
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 8
   2 | 8
   3 | 12
   4 | 18
   5 | 8
   6 | 12
   7 | 13
   8 | 19
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   sign=ABcdEFgh. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 19) */
