/* Q01   8 kyu   The phantom discount
   Filtering and missing values

   Keep only known prices below 20. A free item counts. Keep sku and price.

   Use work.sl_prices. Create the following output.
   work.sl_result   sku, price
   Choose Test or Attempt in SASLegend. */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 2   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=2
   Which item has an unknown price and which one is free? */

/* Prepared inputs */
DATA work.sl_prices;
  INPUT sku :$8. price;
  DATALINES;
Pen 3
Bag 20
Mug 0
Box .
Hat 25
Pad 19
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   sku | price
   Pen | 3
   Mug | 0
   Pad | 19
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Does a missing price pass your filter?
   Pause on your filter when sku = 'Box'. Inspect price before the comparison. Step
   through it and compare with Mug. Which row reaches the output?
   Optional pause: add this on its own line after SET, just before your filter.
   %pry(when=sku = 'Box')
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_prices;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'Pen' AND price = 3) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'Mug' AND price = 0) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'Pad' AND price = 19) */
