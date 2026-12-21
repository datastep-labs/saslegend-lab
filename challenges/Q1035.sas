/* Q1035   5 kyu   The clean invoice file
   Candidate keys and UNIQUEOUT=

   A supplier has phoned about a duplicate payment. Until accounts finishes its investigation, the
   treasurer will release only invoices with an unambiguous paper trail.

   Use PROC SORT to audit work.sl_invoice by vendor and invoice together. Only keys that occur
   exactly once may be paid.
   Return vendor, invoice and amount for payable rows. If a key repeats, reject every copy even when
   the amounts differ.

   Output work.sl_result   vendor (text), invoice (number), amount (number) */

/* Read first   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 10   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=10
   Test a candidate key with one column, then add a second. Look for an output that would prove the
   key is incomplete.
   Can invoice by itself be a reliable key across vendors? */

/* Prepared inputs */
DATA work.sl_invoice;
  INPUT vendor :$1. invoice amount;
  DATALINES;
A 31 16
B 31 7
A 40 22
A 31 19
B 52 11
B 52 11
C 52 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   vendor | invoice | amount
   B | 31 | 7
   A | 40 | 22
   C | 52 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How much can be paid across all vendors?
   Run the program and open WORK.SL_RESULT in Libraries. Give every row in the same
   vendor and invoice group the same decision.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (vendor CHAR(1), invoice num, amount num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=vendor = 'B' AND invoice = 31 AND amount = 7) */
/* @assert row_count(work.sl_result, equals=1, where=vendor = 'A' AND invoice = 40 AND amount = 22) */
/* @assert row_count(work.sl_result, equals=1, where=vendor = 'C' AND invoice = 52 AND amount = 3) */
