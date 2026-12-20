/* Q522   6 kyu   Year tracker · Running line
   Running line in year tracker

   Calculate the ordinal day of the year for each ISO date. January 1 has value 1. Call this result value.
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-01-01
2 A 2024-01-01
3 A 2024-01-02
4 A 2024-03-01
5 B 2023-02-28
6 B 2024-02-29
7 B 2023-01-04
8 B 2023-03-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 2
   3 | 4
   4 | 65
   5 | 59
   6 | 119
   7 | 123
   8 | 183
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2023-02-28. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 65) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 59) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 119) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 123) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 183) */
