/* Q21   7 kyu   Shipping threshold
   SQL and CALCULATED

   A book buyer adds a coupon at checkout. The price drops, and now the shop must decide whether the
   order still earns the shipping offer.

   Calculate subtotal for each order by multiplying qty by price and subtracting one coupon.
   Return id and subtotal for orders worth at least 50 after the coupon.

   Output work.sl_result   id (number), subtotal (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 3   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=3
   Look for a computed column used again within a query. Give the intermediate amount a meaning
   before comparing it with the cutoff.
   How can a calculated amount be used again in the same query? */

/* Prepared inputs */
DATA work.sl_cart;
  INPUT id qty price coupon;
  DATALINES;
1 2 25 0
2 4 14 7
3 1 80 10
4 3 20 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | subtotal
   1 | 50
   3 | 70
   4 | 51
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_cart in Libraries and compare the rows with the
   expected table. Inspect the SAS log for warnings. A PROC statement cannot be stepped
   through with the DATA step debugger.
*/
/* Your program */
PROC SQL;
  /* Your code here. Create work.sl_result. */
QUIT;

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, subtotal num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND subtotal = 50) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND subtotal = 70) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND subtotal = 51) */
