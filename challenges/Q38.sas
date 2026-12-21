/* Q38   4 kyu   Unlisted parts
   Hash lookups

   An old bicycle needs a part that may have left the catalog. The mechanic wants the whole shopping
   list back, including anything that still needs a quote.

   Look up cost by sku for every request. Keep the request id and sku even when the part is unknown.
   Leave cost missing when there is no match. A repeated request still needs its own row.

   Output work.sl_result   id (number), sku (text), cost (number) */

/* Read first   Joshua M. Horstman (2022)
   Getting Started with DATA Step Hash Objects
   PDF page 4   https://www.wuss.org/proceedings/2022/WUSS-2022-Paper-108.pdf#page=4
   Follow the outcome of a lookup as well as the value found. Think about the previous row’s data
   when a new key is absent.
   What should your code do after an unsuccessful key lookup? */

/* Prepared inputs */
DATA work.sl_parts;
  INPUT sku :$5. cost;
  DATALINES;
Ax 4
By 7
;
RUN;

DATA work.sl_requests;
  INPUT id sku :$5.;
  DATALINES;
1 Ax
2 XX
3 By
4 Ax
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | sku | cost
   1 | Ax | 4
   2 | XX | .
   3 | By | 7
   4 | Ax | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_parts?
   If you use a DATA step, stop just after reading the first observation. Watch sku,
   cost as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, sku CHAR(64), cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND sku = 'Ax' AND cost = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND sku = 'XX' AND MISSING(cost)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND sku = 'By' AND cost = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND sku = 'Ax' AND cost = 4) */
