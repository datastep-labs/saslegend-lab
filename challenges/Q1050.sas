/* Q1050   5 kyu   The empty sales cell
   Complete class combinations

   A market manager sees a gap in the sales grid. She needs a row for every stall offering so a day
   without a sale stays visible.

   Use PROC SUMMARY on work.sl_stand. Return every pairing of market and product seen as separate
   levels in the input, even when that pair never occurred.
   For each market and product return orders and units_total. Give an absent pair zero orders and a
   missing total. A recorded zero is a real order.

   Output work.sl_result   market (text), product (text), orders (number), units_total (number) */

/* Read first   Susmita Pattnaik (2012)
   Proc Summary Options Beyond The Basics
   PDF page 6   https://saslexicon.org/SESUG/2012/BB-12.pdf#page=6
   Look at a class combination with no input records. Compare its group count with its missing
   summary statistics.
   How will the output distinguish no order from an order of zero units? */

/* Prepared inputs */
DATA work.sl_stand;
  INPUT market :$1. product :$1. units;
  DATALINES;
A X 3
A X 4
A Y 0
B Y 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   market | product | orders | units_total
   A | X | 2 | 7
   A | Y | 1 | 0
   B | X | 0 | .
   B | Y | 1 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many orders belong to B with product X?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the count and total at
   A Y with the same fields at B X.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (market CHAR(1), product CHAR(1), orders num, units_total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=market = 'A' AND product = 'X' AND orders = 2 AND units_total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=market = 'A' AND product = 'Y' AND orders = 1 AND units_total = 0) */
/* @assert row_count(work.sl_result, equals=1, where=market = 'B' AND product = 'X' AND orders = 0 AND units_total = .) */
/* @assert row_count(work.sl_result, equals=1, where=market = 'B' AND product = 'Y' AND orders = 1 AND units_total = 7) */
