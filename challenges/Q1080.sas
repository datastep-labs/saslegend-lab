/* Q1080   5 kyu   The paid orders club
   Filtering before and after aggregation

   A marketplace is inviting regular sellers to a pilot program. Canceled orders still show in the
   export and could put someone on the list by mistake.

   Use PROC SQL on work.sl_orders. Only rows with state Paid contribute. A seller qualifies with at
   least two paid orders and paid revenue above 20.
   Return seller, orders and revenue for qualifying sellers. Count a paid zero-value order.

   Output work.sl_result   seller (text), orders (number), revenue (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 11   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=11
   Follow the two filtering stages. Work out what is removed before grouping and what is removed
   after the statistics are available.
   Which conditions belong to one purchase and which need the whole seller history? */

/* Prepared inputs */
DATA work.sl_orders;
  INPUT seller :$1. state :$6. amount;
  DATALINES;
A Paid 12
B Paid 22
A Paid 10
B Void 8
C Paid 10
C Paid 10
D Paid 24
D Paid 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   seller | orders | revenue
   A | 2 | 22
   D | 2 | 24
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Why does seller B fail to qualify?
   Run the program and open WORK.SL_RESULT in Libraries. Test a seller on the revenue
   cutoff and a seller with a zero payment.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (seller CHAR(1), orders num, revenue num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=seller = 'A' AND orders = 2 AND revenue = 22) */
/* @assert row_count(work.sl_result, equals=1, where=seller = 'D' AND orders = 2 AND revenue = 24) */
