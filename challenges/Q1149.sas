/* Q1149   5 kyu   Limited edition vouchers
   Advancing the second stream conditionally

   The bookshop has a short stack of signed vouchers. A regular purchase should leave the top
   voucher untouched for the next eligible reader.

   Read work.sl_orders in input order. For orders with gift equal to 1 consume the next unused
   voucher from work.sl_codes with a second SET. Orders with gift equal to 0 must leave the voucher
   stream untouched.
   Return order_id and voucher for every order. Use a blank for orders without a gift, including
   those after a voucher was issued. There are enough vouchers.

   Output work.sl_result   order_id (number), voucher (text) */

/* Read first   Ben Cochran (2017)
   Tackling Unique Problems by Using TWO SET Statements in ONE DATA Step
   PDF page 4   https://saslexicon.org/MWSUG/2017/MWSUG-2017-BB114.pdf#page=4
   Cochran controls a second read with a condition. Pay attention to what is still in the buffer
   when that read is skipped.
   What value can remain in the program data vector when SAS skips a conditional read? */

/* Prepared inputs */
DATA work.sl_orders;
  INPUT order_id gift;
  DATALINES;
10 1
11 0
12 1
13 0
14 1
;
RUN;

DATA work.sl_codes;
  INPUT voucher :$3.;
  DATALINES;
A3
B9
C1
D7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   order_id | voucher
   10 | A3
   11 | (blank)
   12 | B9
   13 | (blank)
   14 | C1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which voucher belongs to order 12?
   Pause after a read. Check the two blank rows after a voucher has already been
   assigned.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (order_id num, voucher CHAR(3));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 10 AND voucher = 'A3') */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 11 AND voucher = '') */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 12 AND voucher = 'B9') */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 13 AND voucher = '') */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 14 AND voucher = 'C1') */
