/* Q49   3 kyu   Live inventory
   Hash aggregation

   The shop stays open during stocktake. Sales and returns for the same part can arrive hours apart,
   with dozens of other parts moving in between.

   Inventory movements for different SKUs are interleaved. Start each sku at zero and add its signed
   qty on every occurrence.
   Return one final balance per sku, including balances that end at zero.

   Output work.sl_result   sku (text), balance (number) */

/* Read first   Paul M. Dorfman and Don Henderson (2015)
   Data Aggregation Using the SAS Hash Object
   PDF page 4   https://support.sas.com/resources/papers/proceedings15/2000-2015.pdf#page=4
   Follow a key that returns after several other keys. Each key needs its own accumulated state,
   even in an interleaved input.
   What state must survive when a key returns after several other keys? */

/* Prepared inputs */
DATA work.sl_moves;
  INPUT sku :$5. qty;
  DATALINES;
A 4
B 2
A -1
C 5
B -2
A 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   sku | balance
   B | 0
   C | 5
   A | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_moves?
   If you use a DATA step, stop just after reading the first observation. Watch sku, qty
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (sku CHAR(64), balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'A' AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'B' AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'C' AND balance = 5) */
