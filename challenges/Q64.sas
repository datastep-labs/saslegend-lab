/* Q64   6 kyu   Ticket typography
   PICTURE digit selectors

   The theater replaced its ticket printer. The old stubs have two blocks of digits, and the ushers
   need the new ones to line up with them.

   Format each whole ticket number from 0 to 999999 as six digits, including leading zeros. Put a
   hyphen between the two groups of three.
   Return the result in a character column named label. A missing ticket gets VOID.

   Output work.sl_result   id (number), label (text) */

/* Read first   Jennifer Lindquist (2019)
   You Ought To Be In Pictures! Dressing up output with the PICTURE format
   PDF page 4   https://saslexicon.org/SESUG/2019/SESUG2019_Paper-178_Final_PDF.pdf#page=4
   A numeric storage value can have a separate printed identity. Digit selectors decide which zeroes
   are visible.
   What must be printed to distinguish a six-digit ticket from the number on it? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id ticket;
  DATALINES;
1 0
2 47
3 12003
4 999999
5 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | label
   1 | 000-000
   2 | 000-047
   3 | 012-003
   4 | 999-999
   5 | VOID
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   ticket as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, label CHAR(40));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND label = '000-000') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND label = '000-047') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND label = '012-003') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND label = '999-999') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND label = 'VOID') */
