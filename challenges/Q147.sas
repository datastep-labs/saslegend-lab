/* Q147   6 kyu   Release a full load
   Filtering a calculated value · loaded pallets

   The transport office will release only pallets that meet its loading target on the rounded
   display. Several loads are near the boundary.

   Set value to the percentage of capacity used. Capacity is positive. Round to the nearest whole
   percent, with exact halves rounded up.
   Keep each id and value at or above 60. Include the exact cutoff.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   When does a subsetting condition evaluate a value calculated on the current row? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. used capacity;
  DATALINES;
1 A 8 10
2 A 3 5
3 A 4 10
4 A 6 10
5 B 4 5
6 B 2 5
7 B 0 8
8 B 1 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 80
   2 | 60
   4 | 60
   5 | 80
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch used=8,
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
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 80) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 80) */
