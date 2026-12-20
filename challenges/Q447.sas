/* Q447   6 kyu   Abandoned bins · Running line
   Running line in abandoned bins

   Count comma-separated positions, including empty positions at either end and between adjacent commas. No
   quotes occur. Call this result value. Return id and the cumulative sum as balance through that record.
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
  INPUT id crew :$2. bins :$32.;
  DATALINES;
1 A Q
2 A A,,B
3 A ,,Z
4 A ,P
5 B D,
6 B X
7 B ,B,C,
8 B ,,,
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 4
   3 | 7
   4 | 9
   5 | 2
   6 | 3
   7 | 7
   8 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bins=D,.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 11) */
