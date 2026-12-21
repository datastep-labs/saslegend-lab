/* Q1157   5 kyu   A safe catalog lookup
   Bounds checks and stale values after POINT=

   The stockroom has been using bookmarks from an older catalog. A reference to a page that no
   longer exists needs a clear gap on the picking slip.

   Read every request in work.sl_wants with a sequential SET. A second SET should use POINT= and
   NOBS= on work.sl_stock to get the product at the requested position.
   A position is valid only if it is a whole number between 1 and the number of stored products.
   Never issue an invalid read. Return request and product, leaving product blank for invalid or
   missing positions.

   Output work.sl_result   request (number), product (text) */

/* Read first   Ben Cochran (2017)
   Tackling Unique Problems by Using TWO SET Statements in ONE DATA Step
   PDF page 4   https://saslexicon.org/MWSUG/2017/MWSUG-2017-BB114.pdf#page=4
   Cochran controls a second read with a condition. Pay attention to what is still in the buffer
   when that read is skipped.
   If the lookup is skipped this time, what value might the previous request have left behind? */

/* Prepared inputs */
DATA work.sl_wants;
  INPUT request pos;
  DATALINES;
1 2
2 .
3 0
4 3
5 4
6 1.5
7 1
;
RUN;

DATA work.sl_stock;
  INPUT product :$5.;
  DATALINES;
Cup
Bowl
Plate
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   request | product
   1 | Bowl
   2 | (blank)
   3 | (blank)
   4 | Plate
   5 | (blank)
   6 | (blank)
   7 | Cup
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which request must be rejected even though its position lies between 1 and 3?
   Trace the requested observation number before each direct read. Focus on the blank
   request immediately after Bowl. It must not inherit the previous product.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (request num, product CHAR(5));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=request = 1 AND product = 'Bowl') */
/* @assert row_count(work.sl_result, equals=1, where=request = 2 AND product = '') */
/* @assert row_count(work.sl_result, equals=1, where=request = 3 AND product = '') */
/* @assert row_count(work.sl_result, equals=1, where=request = 4 AND product = 'Plate') */
/* @assert row_count(work.sl_result, equals=1, where=request = 5 AND product = '') */
/* @assert row_count(work.sl_result, equals=1, where=request = 6 AND product = '') */
/* @assert row_count(work.sl_result, equals=1, where=request = 7 AND product = 'Cup') */
