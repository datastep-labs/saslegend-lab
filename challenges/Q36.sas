/* Q36   5 kyu   Warehouse grid
   Two-dimensional arrays

   Two identical warehouse shelves face the packing table. A picker has asked for a count that
   depends on where a bin sits, even when two bins have the same stock.

   Each warehouse has two shelves with three bins each. Shelf 1 uses a1 through a3 and shelf 2 uses
   b1 through b3.
   Sum only the bins on the shelf selected by the shelf column. Return one units total per id.

   Output work.sl_result   id (number), units (number) */

/* Read first   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 3   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=3
   Sketch a two-dimensional array with one variable in each position. The order of the variables
   determines what each subscript selects.
   How do the two subscripts relate to the stored values? */

/* Prepared inputs */
DATA work.sl_bins;
  INPUT id shelf a1 a2 a3 b1 b2 b3;
  DATALINES;
1 1 1 2 3 7 8 9
2 2 1 2 3 4 5 6
3 2 0 1 2 3 2 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | units
   1 | 6
   2 | 15
   3 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_bins?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   shelf, a1 as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id units);
  SET work.sl_bins;
  LENGTH units 8;
  CALL MISSING(units);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND units = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND units = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND units = 6) */
