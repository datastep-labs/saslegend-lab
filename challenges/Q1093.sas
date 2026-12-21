/* Q1093   6 kyu   Return the unused vouchers
   Exclusion with NOT IN

   The theatre promised to refund unused vouchers. A scanner sent back an empty code, and now the
   accountant’s list of refunds has gone blank.

   Use a PROC SQL subquery to find unused voucher codes in work.sl_issue. A code is used if it
   appears in work.sl_redeem with valid equal to 1.
   Return voucher for every unused code. Failed redemptions leave the voucher available. All codes
   are known and issued once.

   Output work.sl_result   voucher (text) */

/* Read first   Lei Zhang and Danbo Yi (1998)
   Working with Subquery in the SQL procedure
   PDF page 1   https://saslexicon.org/NESUG/1998/p005.pdf#page=1
   Compare scalar and list results. Count the values returned by the inner request before choosing
   how to compare against it.
   Should a failed redemption place a voucher on the exclusion list? */

/* Prepared inputs */
DATA work.sl_issue;
  INPUT voucher :$2.;
  DATALINES;
R1
R2
R3
R4
R5
;
RUN;

DATA work.sl_redeem;
  INPUT voucher :$2. valid;
  DATALINES;
R1 0
R2 1
R2 1
R3 0
R3 1
R5 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   voucher
   R1
   R4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which code with an attempted redemption is still available?
   Run the program and open WORK.SL_RESULT in Libraries. Test a code with mixed outcomes
   and a code that was never attempted.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (voucher CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=voucher = 'R1') */
/* @assert row_count(work.sl_result, equals=1, where=voucher = 'R4') */
