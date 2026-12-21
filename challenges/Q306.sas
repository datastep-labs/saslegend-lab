/* Q306   6 kyu   Three receivers on the ridge
   Row calculation · signal quorum

   A weather balloon sends a test burst. Each station reports three readings, but one antenna
   sometimes goes silent and the required strength varies by test.

   Set value to the number of readings among r1, r2 and r3 that meet or exceed the row’s positive
   limit. Ignore missing readings.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   What numeric values do true and false comparisons contribute to a sum? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A 9 8 7 7
2 A 4 . 9 4
3 A 5 6 7 6
4 A 4 . 6 5
5 B 3 3 3 3
6 B 1 1 1 3
7 B 9 9 9 7
8 B . 1 5 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 3
   2 | 2
   3 | 2
   4 | 1
   5 | 3
   6 | 0
   7 | 3
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 2 in your program?
   If you use a DATA step, pause after SET with the condition id = 2. Watch r1=4, r2=.,
   r3=9. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
