/* Q92   7 kyu   Save a watering round
   Filtering a calculated value · rain gauges

   After a wet day the parks crew can leave a watering truck in the garage. Which gardens recorded
   enough rain to skip a visit?

   Set value to the day’s total rainfall across dawn, noon and dusk. Treat each missing reading as
   zero, even when all three are absent.
   Keep each id and value at or above 6. Include the exact cutoff.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   When does a subsetting condition evaluate a value calculated on the current row? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. dawn noon dusk;
  DATALINES;
1 A 2 . 4
2 A . 8 .
3 A 0 . 4
4 A 3 1 4
5 B 1 5 .
6 B 2 2 0
7 B 1 . .
8 B . . .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 8
   4 | 8
   5 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch dawn=2,
   noon=., dusk=4. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
