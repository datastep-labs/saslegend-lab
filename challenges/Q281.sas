/* Q281   6 kyu   Sunday is stall one
   Row calculation · market weeks

   A market rotates its traders through seven stalls. The first stall opens on Sunday, and a
   handwritten list gives only the sale dates.

   Read the ISO date stamp. Set value to the weekday number, with Sunday equal to 1 and Saturday
   equal to 7.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Joshua M. Horstman (2018)
   Dating for SAS Programmers
   PDF page 8   https://www.wuss.org/proceedings/2018/wuss2018.080.bt.pdf#page=8
   Separate the stored date value from the calendar components you can extract from it. Check a date
   near the end of a week or month.
   What number does the weekday function assign to a Sunday? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2024-01-01
2 A 2024-01-06
3 A 2024-01-04
4 A 2024-01-13
5 B 2024-01-02
6 B 2024-01-03
7 B 2024-01-07
8 B 2024-01-05
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 2
   2 | 7
   3 | 5
   4 | 7
   5 | 3
   6 | 4
   7 | 1
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=2024-01-01. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
