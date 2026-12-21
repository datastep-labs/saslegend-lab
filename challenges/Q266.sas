/* Q266   6 kyu   The pass expires at month end
   Row calculation · days left

   A ticket office sells passes valid through the end of the month. A passenger on the last train
   tonight asks how many more days she gets.

   Set value to the number of days still to come in the month of the ISO date stamp. Exclude stamp
   itself.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Joshua M. Horstman (2018)
   Dating for SAS Programmers
   PDF page 11   https://www.wuss.org/proceedings/2018/wuss2018.080.bt.pdf#page=11
   Compare counting interval boundaries with finding a particular point inside an interval. Focus on
   the alignment argument.
   What alignment chooses a month’s last day without hard-coding the number of days? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-25
2 A 2024-02-25
3 A 2023-02-28
4 A 2025-02-20
5 B 2024-02-23
6 B 2024-06-26
7 B 2024-04-29
8 B 2023-12-23
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 4
   3 | 0
   4 | 8
   5 | 6
   6 | 4
   7 | 1
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=2024-01-25. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
