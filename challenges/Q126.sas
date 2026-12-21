/* Q126   7 kyu   No parcel left on the dock
   Row calculation · parcel batches

   A freight clerk filled the first few trucks and went home. The last handful of parcels may still
   need a whole vehicle.

   Set value to the fewest trucks needed to carry boxes, given each truck’s capacity. A partial load
   needs a truck. An empty shipment needs none.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 9   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=9
   Look at how a fractional requirement becomes a whole observation count. Decide whether the
   partial unit must be kept or discarded here.
   Look at the example that turns a fraction into a whole count. When does a partial group require
   an extra unit? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. boxes capacity;
  DATALINES;
1 A 1 6
2 A 12 2
3 A 0 4
4 A 7 2
5 B 16 3
6 B 24 3
7 B 20 5
8 B 31 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 1
   2 | 6
   3 | 0
   4 | 4
   5 | 6
   6 | 8
   7 | 4
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch boxes=1,
   capacity=6. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
