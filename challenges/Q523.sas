/* Q523   4 kyu   Year tracker · New records
   New records in year tracker

   Calculate the ordinal day of the year for each ISO date. January 1 has value 1. Call this result value.
   Return only the first value of each crew and subsequent values strictly greater than every earlier
   value in that crew. Keep id and value. Use increasing id order within each crew.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 2   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=2
   An all-time peak differs from the preceding observation. Replace the retained peak only on strict
   improvement.
   Should a tie with an existing record create a new record? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-01-04
2 A 2024-02-29
3 A 2023-01-01
4 A 2024-01-01
5 B 2023-03-01
6 B 2024-03-01
7 B 2023-02-28
8 B 2024-01-02
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 60
   5 | 60
   6 | 61
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2023-03-01. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 61) */
