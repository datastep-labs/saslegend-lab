/* Q146   6 kyu   Loaded pallets · Raw readings
   Raw readings in loaded pallets

   Compute the percent filled. Round to the nearest whole percent, with halves rounded up. Capacity is
   positive. Return id and the result as value for every record.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Compute the value at the original row level before changing the shape of the table.
   Which input is most likely to expose a boundary error? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. used capacity;
  DATALINES;
1 A 6 10
2 A 2 5
3 A 4 5
4 A 3 5
5 B 4 10
6 B 1 8
7 B 8 10
8 B 0 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 60
   2 | 40
   3 | 80
   4 | 60
   5 | 40
   6 | 13
   7 | 80
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch used=6,
   capacity=10. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 80) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 80) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
