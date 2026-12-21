/* Q1168   4 kyu   The account drawer
   Ordered hash aggregation and HITER

   Several cashiers are posting transactions into a single stream. At closing time the manager wants
   the account balances in the same order as the paper ledger.

   Use an ordered hash to accumulate signed changes by account in the unsorted input work.sl_drawer.
   Keep accounts whose final balance is zero.
   After all changes, walk the hash with an iterator in ascending account order. Return account,
   balance and place, starting at 1 for the smallest account code.

   Output work.sl_result   account (text), balance (number), place (number) */

/* Read first   Paul M. Dorfman (2016)
   Fundamentals of the The SAS Hash Object
   PDF page 11   https://saslexicon.org/SESUG/2016/HOW-195_Final_PDF.pdf#page=11
   Follow the iterator through an ordered table. Find where traversal starts and how the program
   recognizes the end.
   Why is the order of the final keys independent of the order in which changes arrived? */

/* Prepared inputs */
DATA work.sl_drawer;
  INPUT account :$1. change;
  DATALINES;
C 6
A 4
C -2
B 8
A -4
B 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   account | balance | place
   A | 0 | 1
   B | 9 | 2
   C | 4 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which account takes place 1 even though it ends at zero?
   Pause after a read. Verify that three account keys remain and their balances sum to
   the signed input total.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (account CHAR(1), balance num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=account = 'A' AND balance = 0 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=account = 'B' AND balance = 9 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=account = 'C' AND balance = 4 AND place = 3) */
