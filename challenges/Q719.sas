/* Q719   3 kyu   Billing boundaries · Against the crowd
   Against the crowd in billing boundaries

   Count calendar month boundaries crossed, even when less than a full month elapsed. Dates are ISO strings.
   Call this result value. For each record sum the other values in its crew as others. Set ahead to 1 if
   this value strictly exceeds the mean of the other three, otherwise 0. Return id, others and ahead.

   Write work.sl_result with id, others, ahead.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Retain the individual row alongside its group total. Remove the current observation once when forming a
   peer comparison.
   Should another record with the same value still contribute? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. opened :$32. closed :$32.;
  DATALINES;
1 A 2024-01-07 2024-01-31
2 A 2024-03-02 2024-07-14
3 A 2024-01-31 2024-09-01
4 A 2024-01-11 2024-09-30
5 B 2024-12-31 2025-04-01
6 B 2024-02-28 2024-03-01
7 B 2023-10-25 2024-04-01
8 B 2024-02-29 2024-08-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 20 | 0
   2 | 16 | 0
   3 | 12 | 1
   4 | 12 | 1
   5 | 13 | 0
   6 | 16 | 0
   7 | 11 | 1
   8 | 11 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   opened=2024-12-31, closed=2025-04-01. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, others num, ahead num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 20 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 16 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 12 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 12 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 13 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 16 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 11 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 11 AND ahead = 1) */
