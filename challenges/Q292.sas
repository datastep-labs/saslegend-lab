/* Q292   6 kyu   A late start to the planting season
   Filtering a calculated value · year tracker

   A seed trial flags first shoots from a particular day of the year onwards. Leap day has made last
   year’s calendar an unreliable guide.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
   Keep each id and value at or above 59. Include the exact cutoff.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   When does a subsetting condition evaluate a value calculated on the current row? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-03-01
2 A 2024-01-01
3 A 2023-02-28
4 A 2024-03-01
5 B 2024-02-29
6 B 2023-01-04
7 B 2024-01-02
8 B 2023-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 60
   3 | 59
   4 | 61
   5 | 60
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 59) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 61) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 60) */
