/* Q291   6 kyu   Page sixty of the almanac
   Row calculation · year tracker

   A printer numbers an almanac from January 1. The proofreader has found two different dates on
   page sixty of successive editions.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Derek Morgan (2015)
   Demystifying Date and Time Intervals
   PDF page 2   https://support.sas.com/resources/papers/proceedings15/2460-2015.pdf#page=2
   Sketch the interval boundaries between the two dates. A short elapsed time can still cross a
   calendar boundary.
   How does an elapsed day count differ from a one-based day number? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-01-04
2 A 2023-03-01
3 A 2024-02-29
4 A 2024-03-01
5 B 2023-01-01
6 B 2023-02-28
7 B 2024-01-01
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
   3 | 60
   4 | 61
   5 | 1
   6 | 59
   7 | 1
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=2023-01-04. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 61) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 59) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 2) */
