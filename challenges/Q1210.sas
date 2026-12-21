/* Q1210   5 kyu   The wholesale price break
   Quantity discounts with storage charges

   A wrapper supplier offers a lower unit price if Nia buys more than she needs. The storeroom
   charges for every leftover roll, and the final shelf ends at 250.

   Buy between 180 and 250 whole rolls. Each row of work.sl_breaks is an inclusive price band from
   lo through hi. Pay unit euros on every roll in the order and fee once. Store each roll beyond 180
   for another 2 euros.
   Choose the quantity with minimum combined cost, breaking a tie with fewer rolls. Return rolls,
   purchase (including fee), storage and total.

   Output work.sl_result   rolls (number), purchase (number), storage (number), total (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 19.5. The case and data are original to SASLegend. */

/* Read first   Sherry Xu (2017)
   Key Components and Finished Products Inventory Optimization for a Multi-Echelon Assembly System
   PDF page 7   https://support.sas.com/resources/papers/proceedings17/SAS0593-2017.pdf#page=7
   The final example separates fixed and variable ordering costs and contrasts suppliers with
   different lead times.
   Can ordering extra units lower the bill even after paying to store them? */

/* Prepared inputs */
DATA work.sl_breaks;
  INPUT lo hi unit fee;
  DATALINES;
1 199 6 40
200 279 5 20
280 500 3 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   rolls | purchase | storage | total
   200 | 1020 | 40 | 1060
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If Nia orders 200 rolls, how many will attract a storage charge?
   Run the program and open WORK.SL_RESULT in Libraries. The cheapest listed rate starts
   beyond the shelf limit and must never win.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (rolls num, purchase num, storage num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=rolls = 200 AND purchase = 1020 AND storage = 40 AND total = 1060) */
