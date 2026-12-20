/* Q512   6 kyu   Market weeks · Running line
   Running line in market weeks

   Return the weekday number of an ISO date with Sunday numbered 1 and Saturday numbered 7. Call this result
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-05
2 A 2024-01-04
3 A 2024-01-07
4 A 2024-01-01
5 B 2024-01-03
6 B 2024-01-06
7 B 2024-01-13
8 B 2024-01-02
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 6
   2 | 11
   3 | 12
   4 | 14
   5 | 4
   6 | 11
   7 | 18
   8 | 21
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-01-03. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 21) */
