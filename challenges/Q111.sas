/* Q111   7 kyu   The judge who always gives ten
   Row calculation · judge panel

   A festival judge is famously generous. The director wants one score per performance that resists
   a single extreme vote.

   Set value to the middle of the three integer scores after sorting them numerically. Repeated
   scores occupy separate positions.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 2   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=2
   Match each requested statistic to the set of numbers it summarizes. Here the summary might
   concern a row of scores or a whole crew.
   Look at the summary functions. Which one depends on the middle position after ordering? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. j1 j2 j3;
  DATALINES;
1 A 9 6 1
2 A 0 1 9
3 A 8 9 7
4 A 6 6 8
5 B 0 2 0
6 B 4 1 5
7 B 4 5 3
8 B 8 8 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 1
   3 | 8
   4 | 6
   5 | 0
   6 | 4
   7 | 4
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch j1=9, j2=6,
   j3=1. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
