/* Q18   5 kyu   The empty shelf
   PROC SUMMARY and merging

   Compute total sold per catalog sku. Report zero for unsold items and ignore transactions outside the catalog.

   Use work.sl_catalog and work.sl_transactions. Create the following output.
   work.sl_result   sku, units
   Choose Test or Attempt in SASLegend. */

/* Read first   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 17   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=17
   What happens when a catalog row has no matching sale? */

/* Prepared inputs */
DATA work.sl_catalog;
  INPUT sku :$5.;
  DATALINES;
A
B
C
;
RUN;

DATA work.sl_transactions;
  INPUT sku :$5. sold;
  DATALINES;
A 2
C 1
A 4
D 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   sku | units
   A | 6
   B | 0
   C | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_catalog?
   If you use a DATA step, stop just after reading the first observation. Watch sku as
   you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (sku CHAR(64), units num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'A' AND units = 6) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'B' AND units = 0) */
/* @assert row_count(work.sl_result, equals=1, where=sku = 'C' AND units = 1) */
