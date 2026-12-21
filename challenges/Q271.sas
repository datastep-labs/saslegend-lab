/* Q271   6 kyu   The relief boat arrives
   Row calculation · watch changes

   A lighthouse keeper logs the exact instant the relief boat ties up. The duty board has a single
   square for each hour, including midnight.

   Read stamp as a SAS datetime string. Set value to its hour on a 24-hour clock, from 0 to 23.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Derek Morgan (2024)
   The Essentials of SAS Dates and Times
   PDF page 13   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-143.pdf#page=13
   Match a date or time component with the kind of SAS value it expects. Check the boundaries of an
   hour before using the component.
   Which part of a datetime supplies the hour and which parts can you ignore? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 06JAN2024:04:00:00
2 A 02JAN2024:00:20:00
3 A 07JAN2024:01:00:00
4 A 08JAN2024:08:50:00
5 B 04JAN2024:04:59:59
6 B 05JAN2024:06:30:00
7 B 01JAN2024:06:30:00
8 B 03JAN2024:08:00:00
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 0
   3 | 1
   4 | 8
   5 | 4
   6 | 6
   7 | 6
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=06JAN2024:04:00:00. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
