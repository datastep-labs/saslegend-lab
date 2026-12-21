/* Q17   6 kyu   Column detective
   PROC CONTENTS and metadata

   An old warehouse terminal has little space for text. Before moving the inventory file, its
   installer needs the declared size of every text field.

   Read the column definitions of the inventory table. Return one row per character column.
   Put its lowercase name in field and its allocated width in bytes. Ignore numeric columns.

   Output work.sl_result   field (text), bytes (number) */

/* Related reading   Arthur L. Carpenter (2017)
   Building Intelligent Macros: Using Metadata Functions with the SAS Macro Language
   PDF page 5   https://support.sas.com/resources/papers/proceedings17/0835-2017.pdf#page=5
   Look at what the table descriptor reveals before the first observation is read. An absent field
   and a field containing a missing value require different decisions.
   Which attributes of an empty table would still be available? */

/* Prepared inputs */
DATA work.sl_inventory;
  INPUT sku :$6. bin :$12. qty;
  DATALINES;
AB A12 7
XY B01 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   field | bytes
   bin | 12
   sku | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_inventory?
   If you use a DATA step, stop just after reading the first observation. Watch sku,
   bin, qty as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (field CHAR(64), bytes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'sku' AND bytes = 6) */
/* @assert row_count(work.sl_result, equals=1, where=field = 'bin' AND bytes = 12) */
