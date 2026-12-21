/* Q1047   7 kyu   A total for each counter
   Unsorted CLASS groups with NWAY

   The ticket desks sent their receipts in three envelopes, each in a different order. The cashier
   needs one closing figure for each desk.

   Use PROC SUMMARY to add tickets across all entries for each desk in work.sl_desks. The same desk
   can appear in separate parts of the input.
   Return one row per desk with desk and sold. Exclude the overall total.

   Output work.sl_result   desk (text), sold (number) */

/* Read first   Christianna S. Williams (2008)
   Any WAY you Want it: Getting the Right TYPEs of Observations Out of PROC SUMMARY or MEANS
   PDF page 3   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/087-2008.pdf#page=3
   Compare the default output with NWAY. Identify which rows still use every CLASS variable.
   Which rows in a standard summary are at a higher level than desk? */

/* Prepared inputs */
DATA work.sl_desks;
  INPUT desk :$1. tickets;
  DATALINES;
B 2
A 6
C 0
A 4
B 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   desk | sold
   A | 10
   B | 5
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many output observations are needed?
   Run the program and open WORK.SL_RESULT in Libraries. Keep the desk that sold zero
   tickets and remove any combined total.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (desk CHAR(1), sold num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=desk = 'A' AND sold = 10) */
/* @assert row_count(work.sl_result, equals=1, where=desk = 'B' AND sold = 5) */
/* @assert row_count(work.sl_result, equals=1, where=desk = 'C' AND sold = 0) */
