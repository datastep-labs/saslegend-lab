/* Q716   6 kyu   Billing boundaries · Spread report
   Spread report in billing boundaries

   Count calendar month boundaries crossed, even when less than a full month elapsed. Dates are ISO strings.
   Call this result value. For each crew report crew, smallest, largest and spread. Spread is the
   difference between that crew’s largest and smallest value.

   Write work.sl_result with crew, smallest, largest, spread.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   When every selected column is grouped or summarized, the output has one row per group.
   How does the number of input rows relate to the number of output groups? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. opened :$32. closed :$32.;
  DATALINES;
1 A 2023-10-25 2024-04-01
2 A 2024-01-07 2024-01-31
3 A 2024-01-31 2024-09-01
4 A 2024-12-31 2025-04-01
5 B 2024-03-02 2024-07-14
6 B 2024-02-28 2024-03-01
7 B 2024-02-29 2024-08-01
8 B 2024-01-11 2024-09-30
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | smallest | largest | spread
   A | 0 | 8 | 8
   B | 1 | 8 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   opened=2024-03-02, closed=2024-07-14. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND smallest = 0 AND largest = 8 AND spread = 8) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND smallest = 1 AND largest = 8 AND spread = 7) */
