/* Q457   6 kyu   Badge suffixes · Running line
   Running line in badge suffixes

   Read the final hyphen-separated token as an integer. Leading zeroes carry no numeric weight. Call this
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
  INPUT id crew :$2. badge :$32.;
  DATALINES;
1 A W-01
2 A Z-008
3 A NE-X-08
4 A R-A-4
5 B E-006
6 B Q-6
7 B S-004
8 B N-0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 9
   3 | 17
   4 | 21
   5 | 6
   6 | 12
   7 | 16
   8 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch badge=E-006.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 21) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 16) */
