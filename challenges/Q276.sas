/* Q276   6 kyu   A crossing that ends tomorrow
   Row calculation · night ferry

   A night ferry sails before midnight and ties up at dawn. The captain pays the crew for whole
   hours at sea and wants to check the timesheet.

   Set value to the number of whole hours from depart to dock. A smaller arrival time means the next
   day. Identical times mean zero elapsed hours.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Joshua M. Horstman (2018)
   Dating for SAS Programmers
   PDF page 9   https://www.wuss.org/proceedings/2018/wuss2018.080.bt.pdf#page=9
   Trace the hours, minutes and seconds separately. A clock returns to zero at midnight, even when a
   journey continues.
   In what units does SAS store a clock time, and what happens at midnight? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. depart :$32. dock :$32.;
  DATALINES;
1 A 23:00 00:00
2 A 09:30 14:15
3 A 01:30 01:30
4 A 05:15 13:15
5 B 17:00 23:00
6 B 00:10 04:10
7 B 23:45 07:45
8 B 22:00 04:00
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 1
   2 | 4
   3 | 0
   4 | 8
   5 | 6
   6 | 4
   7 | 8
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   depart=23:00, dock=00:00. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
