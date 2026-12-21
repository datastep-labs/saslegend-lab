/* Q286   7 kyu   Four colours in the barn
   Row calculation · harvest seasons

   A cooperative paints a different colour on the crates for each calendar quarter. A harvest on the
   last day of September has started an argument.

   For each ISO harvest date, set value to its calendar quarter. January through March is quarter 1
   and October through December is quarter 4.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Derek Morgan (2024)
   The Essentials of SAS Dates and Times
   PDF page 22   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-143.pdf#page=22
   Use the interval table to locate the four starting months of the calendar quarters. Check the two
   dates on either side of a boundary.
   Which dates mark the beginning of each new calendar quarter? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2024-07-01
2 A 2024-09-30
3 A 2024-04-01
4 A 2024-03-31
5 B 2023-12-31
6 B 2025-10-01
7 B 2024-06-30
8 B 2024-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 3
   2 | 3
   3 | 2
   4 | 1
   5 | 4
   6 | 4
   7 | 2
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   harvest=2024-07-01. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
