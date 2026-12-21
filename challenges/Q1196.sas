/* Q1196   7 kyu   A line per shop
   Grouped sums in PROC REPORT with OUT=

   A shop manager glanced at the sales slips and celebrated a record day. Several bundles of returns
   are still sitting under the counter.

   Use PROC REPORT on work.sl_shop to make one report line per shop. Sum the signed sales within
   each shop. Negative sales are returns and a zero total must still appear.
   Save the report as work.sl_result, keeping only shop and sales. Exclude report bookkeeping
   fields.

   Output work.sl_result   shop (text), sales (number) */

/* Read first   Kirk Paul Lafler (2017)
   An Introduction to PROC REPORT
   PDF page 3   https://saslexicon.org/SCSUG/2017/An-Introduction-to-PROC-REPORT-SCSUG-2017.pdf#page=3
   Find the report option for saving a SAS table. Separate the report’s data from its visual
   presentation.
   Which report option makes the computed report data available for a later SAS step? */

/* Prepared inputs */
DATA work.sl_shop;
  INPUT shop :$1. sales;
  DATALINES;
B 8
A 4
B -3
C 2
A 6
C -2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   shop | sales
   A | 10
   B | 5
   C | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What sales amount belongs to shop C?
   Run the program and open WORK.SL_RESULT in Libraries. Check that each shop
   contributes one row and there is no report-specific helper column.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (shop CHAR(1), sales num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'A' AND sales = 10) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'B' AND sales = 5) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'C' AND sales = 0) */
