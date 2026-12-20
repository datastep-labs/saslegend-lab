/* Q246   7 kyu   Token stacks · Raw readings
   Raw readings in token stacks

   Repeat the token the indicated number of times with no separators, then measure its length. Zero copies
   produce zero. Return id and the result as value for every record.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 11   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=11
   Compute the value at the original row level before changing the shape of the table.
   Which input is most likely to expose a boundary error? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. token :$32. copies;
  DATALINES;
1 A ABCD 2
2 A z 0
3 A OK 2
4 A flux 1
5 B abc 2
6 B w 1
7 B AB 4
8 B xy 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 8
   2 | 0
   3 | 4
   4 | 4
   5 | 6
   6 | 1
   7 | 8
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch token=ABCD,
   copies=2. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
