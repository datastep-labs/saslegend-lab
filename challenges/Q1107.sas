/* Q1107   6 kyu   Separate inflow from outflow
   Conditional sums with CASE

   A treasurer sees almost no change in a club account. The committee wants to know whether money
   sat still or a busy month just happened to balance.

   Use PROC SQL to total credits and debits on separate columns per account in work.sl_cash. Kind C
   is a credit and D is a debit. The amounts are unsigned.
   Return acct, credits and debits. Write zero when a side has no transactions.

   Output work.sl_result   acct (text), credits (number), debits (number) */

/* Read first   Kirk Paul Lafler (2011)
   Conditional Processing Using the Case Expression in PROC SQL
   PDF page 5   https://saslexicon.org/WUSS/2011/2011-00167-coders-Papers_Lafler_K_72492.pdf#page=5
   Compare the searched CASE example with a simple value lookup. Consider which conditions overlap
   and which one should take priority.
   When a debit is processed, what value should it contribute to the credit total? */

/* Prepared inputs */
DATA work.sl_cash;
  INPUT acct :$1. kind :$1. amount;
  DATALINES;
A C 6
A D 2
B D 4
A C 5
C C 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   acct | credits | debits
   A | 11 | 2
   B | 0 | 4
   C | 3 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What do the two fields show for B?
   Run the program and open WORK.SL_RESULT in Libraries. Recombining credits and debits
   should give each account’s gross movement.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (acct CHAR(1), credits num, debits num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=acct = 'A' AND credits = 11 AND debits = 2) */
/* @assert row_count(work.sl_result, equals=1, where=acct = 'B' AND credits = 0 AND debits = 4) */
/* @assert row_count(work.sl_result, equals=1, where=acct = 'C' AND credits = 3 AND debits = 0) */
