/* Q21   7 kyu   Shipping threshold
   SQL and CALCULATED

   Calculate subtotal as qty times price less one coupon per order. Keep orders with subtotal of at least 50.

   Use work.sl_cart. Create the following output.
   work.sl_result   id, subtotal
   Choose Test or Attempt in SASLegend. */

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
