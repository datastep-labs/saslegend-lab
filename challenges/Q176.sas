/* Q176   6 kyu   The fifth kilo
   Row calculation · crate tariffs

   A porter has quoted a shipment using one flat rate. The shipping clerk needs the correct charge
   once the heavier kilos enter a different tariff.

   Set value to the total shipping charge. Each of the first five kilograms costs one credit. Each
   kilogram above five costs three credits.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Arthur L. Carpenter (2016)
   Building and Using User Defined Formats
   PDF page 3   https://support.sas.com/resources/papers/proceedings16/4021-2016.pdf#page=3
   Inspect the examples of open and closed range endpoints. A boundary value should belong to
   exactly one label.
   Look at adjacent numeric ranges. Which tier owns the fifth kilogram and which owns the sixth? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. kg;
  DATALINES;
1 A 9
2 A 5
3 A 7
4 A 0
5 B 1
6 B 4
7 B 8
8 B 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 17
   2 | 5
   3 | 11
   4 | 0
   5 | 1
   6 | 4
   7 | 14
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch kg=9. Step
   through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
