/* Q08   6 kyu   The last order wins
   Sorting and FIRST.

   A print shop accepts a replacement order right up to closing time. The press can take just one
   version per customer, and several arrived on the same day.

   Choose one order per account. Take the highest day_no first. When orders share that day, choose
   the highest order_id.

   Output work.sl_result   acct (text), day_no (number), order_id (number) */

/* Read first   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 8   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=8
   Follow one group through the sort. Try reversing the order of the final key and see which
   observation would come first.
   What determines the surviving record when two keys compare equal? */

/* Prepared inputs */
DATA work.sl_orders;
  INPUT acct :$4. day_no order_id;
  DATALINES;
B 2 3
A 4 7
A 3 8
B 2 9
C 1 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   acct | day_no | order_id
   A | 4 | 7
   B | 2 | 9
   C | 1 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_orders?
   If you use a DATA step, stop just after reading the first observation. Watch acct,
   day_no, order_id as you step to the next row. If you use a procedure, inspect its
   output in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (acct CHAR(64), day_no num, order_id num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=acct = 'A' AND day_no = 4 AND order_id = 7) */
/* @assert row_count(work.sl_result, equals=1, where=acct = 'B' AND day_no = 2 AND order_id = 9) */
/* @assert row_count(work.sl_result, equals=1, where=acct = 'C' AND day_no = 1 AND order_id = 4) */
