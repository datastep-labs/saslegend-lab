/* Q11   7 kyu   One row per delivery
   DO loops and OUTPUT

   Each box on the loading dock needs its own label. The driver has handed you a list of deliveries
   and a printer that prints once per row.

   Write one row per box in each delivery. Number box_no from 1 through boxes within each id. Omit
   deliveries with zero boxes.

   Output work.sl_result   id (number), box_no (number) */

/* Read first   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   Watch a single observation expand into several output rows. Pay attention to which values change
   on successive loop iterations.
   How many output records should one input produce? */

/* Prepared inputs */
DATA work.sl_deliveries;
  INPUT id boxes;
  DATALINES;
1 3
2 0
3 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | box_no
   1 | 1
   1 | 2
   1 | 3
   3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_deliveries?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   boxes as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=id box_no);
  SET work.sl_deliveries;
  LENGTH box_no 8;
  CALL MISSING(box_no);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND box_no = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND box_no = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND box_no = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND box_no = 1) */
