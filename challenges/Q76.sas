/* Q76   5 kyu   The print queue
   Ordered SQL macro lists

   A printer dropped a repeated item from a packing list. The warehouse manager points out that two
   identical labels may belong on two different boxes.

   Keep manifest rows with active equal to 1. Order them by increasing seq, preserving repeated
   items.
   Return one row with a character variable named queue. Separate adjacent item codes with a single
   slash and leave no slash at either end.

   Output work.sl_result   queue (text) */

/* Read first   Ronald J. Fehd (2024)
   List Processing using SQL Select Into to Replace Call Symputx Creating Indexed Arrays of Macro
   Variables
   PDF page 8   https://saslexicon.org/MWSUG/2024/MWSUG-2024-BB-022.pdf#page=8
   An ordered query can generate the list consumed by the next step. The list order is part of the
   output contract.
   Does the source order tell you which field should be printed first? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT seq item :$8. active;
  DATALINES;
4 ink 1
2 foil 0
5 wax 1
1 wax 1
3 dye 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   queue
   wax/dye/ink/wax
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch seq,
   item, active as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (queue CHAR(40));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=queue = 'wax/dye/ink/wax') */
