/* Q96   7 kyu   Silence or a zero?
   Row calculation · radio towers

   The radio crew is replacing receivers that never answer a test call. An answer of zero still
   proves a receiver is alive.

   Set value to the number of receivers reporting a measurement. A numeric zero counts as a report
   and a dot means no report.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 14   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=14
   Focus on the examples that summarize several fields in a single observation. Check which values
   participate in each calculation.
   How can you count observed numbers independently of their size? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. north east south west;
  DATALINES;
1 A 1 3 . .
2 A . . . .
3 A 1 1 1 1
4 A . 1 0 1
5 B 2 3 4 5
6 B 1 . 2 3
7 B 1 . . .
8 B 0 . 2 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 2
   2 | 0
   3 | 4
   4 | 3
   5 | 4
   6 | 3
   7 | 1
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch north=1,
   east=3, south=.. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 2) */
