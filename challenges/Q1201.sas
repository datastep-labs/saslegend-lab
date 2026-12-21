/* Q1201   8 kyu   Before the first ferry
   Compare delivered prices under two limits

   The first ferry will bring 60 traders to Harbor Market. Mira has promised each a crate, and the
   supplier with the cheapest sticker price might leave people empty-handed.

   Choose one supplier from work.sl_quotes to deliver all 60 crates by 08:00. Capacity is the number
   available and hour is the arrival hour. Delivery exactly at 8 is fine.
   Pay unit euros per crate plus freight once. Return supplier and total for the lowest feasible
   bill in work.sl_result. The best feasible offer is unique.

   Output work.sl_result   supplier (text), total (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 1.4. The case and data are original to SASLegend. */

/* Read first   Sherry Xu (2017)
   Key Components and Finished Products Inventory Optimization for a Multi-Echelon Assembly System
   PDF page 7   https://support.sas.com/resources/papers/proceedings17/SAS0593-2017.pdf#page=7
   The final example separates fixed and variable ordering costs and contrasts suppliers with
   different lead times.
   When does a lower price per crate cease to be a good deal? */

/* Prepared inputs */
DATA work.sl_quotes;
  INPUT supplier :$8. capacity hour unit freight;
  DATALINES;
Pier 60 8 4 44
Bay 90 7 5 0
Reed 80 9 3 16
Elm 55 6 3 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   supplier | total
   Pier | 284
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which offer has enough crates but would arrive too late?
   Run the program and open WORK.SL_RESULT in Libraries. Check that capacity is a limit
   and the invoice covers just 60 crates.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (supplier CHAR(8), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=supplier = 'Pier' AND total = 284) */
