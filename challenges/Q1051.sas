/* Q1051   6 kyu   Keep just two levels
   Selecting subtotals with TYPES

   The store owner is boarding a train. The only figures she wants by text are each zone’s takings
   and the total for the whole store.

   Use PROC SUMMARY on work.sl_tills to produce one subtotal per zone and one grand total for all
   zones. Each input record is a sale at a till.
   Keep zone and revenue. Use a blank zone for the grand total. Exclude till and zone-by-till
   breakdowns.

   Output work.sl_result   zone (text), revenue (number) */

/* Read first   Christianna S. Williams (2008)
   Any WAY you Want it: Getting the Right TYPEs of Observations Out of PROC SUMMARY or MEANS
   PDF page 5   https://support.sas.com/resources/papers/proceedings/pdfs/sgf2008/087-2008.pdf#page=5
   Find the request for the overall analysis alongside specific subtotals. Think about which
   grouping fields are blank at each level.
   Which grouping fields should be active on the grand total row? */

/* Prepared inputs */
DATA work.sl_tills;
  INPUT zone :$1. till :$1. sale;
  DATALINES;
N X 3
S X 4
N Y 8
S Y 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   zone | revenue
   N | 11
   S | 10
   (blank) | 21
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which number should appear beside the blank zone?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the grand total
   equals the sum of the two subtotals.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (zone CHAR(1), revenue num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=zone = 'N' AND revenue = 11) */
/* @assert row_count(work.sl_result, equals=1, where=zone = 'S' AND revenue = 10) */
/* @assert row_count(work.sl_result, equals=1, where=zone = '' AND revenue = 21) */
