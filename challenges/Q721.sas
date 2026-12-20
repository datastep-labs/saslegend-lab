/* Q721   6 kyu   Member milestones · Spread report
   Spread report in member milestones

   Count completed full years as of today_iso. Both dates are ISO strings. Call this result value. For each
   crew report crew, smallest, largest and spread. Spread is the difference between that crew’s largest
   and smallest value.

   Write work.sl_result with crew, smallest, largest, spread.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   When every selected column is grouped or summarized, the output has one row per group.
   How does the number of input rows relate to the number of output groups? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2020-03-01 2024-03-15
2 A 2015-03-10 2024-03-09
3 A 2017-05-04 2023-05-04
4 A 2018-06-04 2024-06-04
5 B 2024-01-01 2025-01-01
6 B 2019-08-01 2023-08-01
7 B 2016-12-12 2024-12-12
8 B 2023-12-31 2024-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 4 | 8 | 4
   B | 0 | 8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2024-01-01, today_iso=2025-01-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), smallest num, largest num, spread num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 4 AND largest = 8 AND spread = 4) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 0 AND largest = 8 AND spread = 8) */
