/* Q12   5 kyu   Closing balances
   RETAIN and LAST.

   Keep the final known balance for each wallet. A wallet without readings must have a missing closing value.

   Use work.sl_wallets. Create the following output.
   work.sl_result   wallet, closing
   Choose Test or Attempt in SASLegend. */

/* Read first   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 2   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=2
   How should the next group start when a balance is unknown? */

/* Prepared inputs */
DATA work.sl_wallets;
  INPUT wallet :$3. tick balance;
  DATALINES;
A 1 11
A 2 17
A 3 .
B 1 .
C 1 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   wallet | closing
   A | 17
   B | .
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_wallets?
   If you use a DATA step, stop just after reading the first observation. Watch wallet,
   tick, balance as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_wallets;
  LENGTH closing 8;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=wallet = 'A' AND closing = 17) */
/* @assert row_count(work.sl_result, equals=1, where=wallet = 'B' AND MISSING(closing)) */
/* @assert row_count(work.sl_result, equals=1, where=wallet = 'C' AND closing = 0) */
