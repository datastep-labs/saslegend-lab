/* Q754   3 kyu   Year tracker · Against the crowd
   Against the crowd in year tracker

   Calculate the ordinal day of the year for each ISO date. January 1 has value 1. Call this result value.
   For each record sum the other values in its crew as others. Set ahead to 1 if this value strictly
   exceeds the mean of the other three, otherwise 0. Return id, others and ahead.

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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-02
2 A 2023-01-04
3 A 2023-01-01
4 A 2024-02-29
5 B 2024-03-01
6 B 2023-02-28
7 B 2024-01-01
8 B 2023-03-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 65 | 0
   2 | 63 | 0
   3 | 66 | 0
   4 | 7 | 1
   5 | 120 | 1
   6 | 122 | 1
   7 | 180 | 0
   8 | 121 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-03-01. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 65 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 63 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 66 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 7 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 120 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 122 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 180 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 121 AND ahead = 1) */
