/* Q1081   7 kyu   The catalog lookup
   Inner joins and table aliases

   The order desk can issue a charge only when it can point to a catalog price. Some orders arrived
   just as the catalog changed.

   Use PROC SQL to match the orders in work.sl_order to work.sl_catalog by sku. Keep orders with a
   listed price only.
   Return order_id and charge, calculated as units times price. Keep separate orders for the same
   sku.

   Output work.sl_result   order_id (number), charge (number) */

/* Read first   Kirk Paul Lafler and Charu Shankar (2017)
   One-to-One, One-to-Many, and Many-to-Many Joins Using PROC SQL
   PDF page 5   https://saslexicon.org/WUSS/2017/2017-124_Final_Paper_PDF.pdf#page=5
   Follow each alias back to its input table. Distinguish a shared join key from a field that
   appears on only one side.
   Which side of the join can match the same product record more than once? */

/* Prepared inputs */
DATA work.sl_order;
  INPUT order_id sku :$1. units;
  DATALINES;
1 A 2
2 B 3
3 A 4
4 D 1
;
RUN;

DATA work.sl_catalog;
  INPUT sku :$1. price;
  DATALINES;
A 5
B 8
C 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   order_id | charge
   1 | 10
   2 | 24
   3 | 20
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many charges use the price of A?
   Run the program and open WORK.SL_RESULT in Libraries. Check that a catalog item
   without an order and an order without a price both disappear.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (order_id num, charge num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 1 AND charge = 10) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 2 AND charge = 24) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 3 AND charge = 20) */
