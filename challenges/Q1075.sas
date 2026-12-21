/* Q1075   6 kyu   The reorder threshold
   Reusing a computed field with CALCULATED

   The stockroom looks full, but several shelves are reserved for collections. The buyer needs a
   list of items that will run short once those orders leave.

   Use PROC SQL on work.sl_stockroom. Available stock is onhand less held. Keep items whose
   available stock falls strictly below target.
   Return sku, available and need. The last field is target minus available. Allow negative
   availability when more units are promised than held in stock.

   Output work.sl_result   sku (text), available (number), need (number) */

/* Read first   Christianna S. Williams (2011)
   PROC SQL for DATA Step Die-Hards
   PDF page 5   https://saslexicon.org/NESUG/2011/ps05.pdf#page=5
   Find the calculated column and its alias. Check which keyword is used when the alias is
   referenced by the same query.
   Which expression can be named once and reused in both another column and the row filter? */

/* Prepared inputs */
DATA work.sl_stockroom;
  INPUT sku :$1. onhand held target;
  DATALINES;
A 10 3 8
B 8 2 6
C 3 5 4
D 7 0 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   sku | available | need
   A | 7 | 1
   C | -2 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many units does C need to reach target?
   Run the program and open WORK.SL_RESULT in Libraries. Check an item exactly on target
   and an item with more commitments than inventory.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (sku CHAR(1), available num, need num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'A' AND available = 7 AND need = 1) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'C' AND available = -2 AND need = 6) */
