/* Q12   5 kyu   Closing balances
   RETAIN and LAST.

   A night bus loses its network connection in the tunnel. The wallet reader reports blanks just
   before closing, and the conductor needs the last reliable figures.

   The rows are ordered by wallet and tick. Report one closing balance per wallet using its last
   known reading.
   Leave closing missing for wallets with no known reading. Zero is a known balance.

   Output work.sl_result   wallet (text), closing (number) */

/* Related reading   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 2   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=2
   Follow one balance across several observations. Mark the first row belonging to the next wallet.
   What must a retained value forget when the group changes? */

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
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (wallet CHAR(64), closing num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=wallet = 'A' AND closing = 17) */
/* @assert row_count(work.sl_result, equals=1, where=wallet = 'B' AND MISSING(closing)) */
/* @assert row_count(work.sl_result, equals=1, where=wallet = 'C' AND closing = 0) */
