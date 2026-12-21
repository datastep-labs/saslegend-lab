/* Q146   6 kyu   How full is the load?
   Row calculation · loaded pallets

   The driver’s tablet shows whole percentages. The warehouse measures each pallet in units and
   loads different pallet sizes on the same truck.

   Set value to the percentage of capacity used. Capacity is positive. Round to the nearest whole
   percent, with exact halves rounded up.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Jonas V. Bilenas (2010)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 10   https://saslexicon.org/NESUG/2010/sa12.pdf#page=10
   Look at how rounding can change the number of distinct scores. Decide when to round in a sequence
   of calculations.
   How can rounding change whether two measurements tie? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. used capacity;
  DATALINES;
1 A 6 10
2 A 2 5
3 A 4 5
4 A 3 5
5 B 4 10
6 B 1 8
7 B 8 10
8 B 0 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 60
   2 | 40
   3 | 80
   4 | 60
   5 | 40
   6 | 13
   7 | 80
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch used=6,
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 80) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 80) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
