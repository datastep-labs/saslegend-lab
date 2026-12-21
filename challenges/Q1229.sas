/* Q1229   4 kyu   How many picnic baskets?
   A one-period order with salvage value

   The bread goes stale at sunset. Ada can prepare up to 60 picnic baskets at dawn and sell any
   leftovers to a hostel at the end of the day.

   Work.sl_picnic gives demand and its relative frequency in weight. Choose one whole quantity from
   0 to 60 before demand is known. Pay 3 euros per basket prepared, sell up to demand at 7 each and
   receive the salvage rate in work.sl_hostel for every leftover.
   Maximize expected profit, the sum of scenario profits times weights divided by total weight.
   Break ties with the smaller order. Return baskets and expected. Unsatisfied customers leave
   without a sale.

   Output work.sl_result   baskets (number), expected (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 19.4. The case and data are original to SASLegend. */

/* Read first   Sherry Xu (2017)
   Key Components and Finished Products Inventory Optimization for a Multi-Echelon Assembly System
   PDF page 5   https://support.sas.com/resources/papers/proceedings17/SAS0593-2017.pdf#page=5
   Xu links demand during the lead time to the stock target and the expected backlog.
   Why can the value of leftover stock affect the morning order even when demand stays unchanged? */

/* Prepared inputs */
DATA work.sl_picnic;
  INPUT demand weight;
  DATALINES;
20 1
40 2
60 1
;
RUN;

DATA work.sl_hostel;
  INPUT salvage;
  DATALINES;
1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   baskets | expected
   40 | 130
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If Ada prepares 40 baskets and sells 20 at the market, what is her profit after the
   hostel collection?
   Run the program and open WORK.SL_RESULT in Libraries. For each scenario, baskets sold
   at the market plus baskets sent to the hostel must equal the original order.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (baskets num, expected num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=baskets = 40 AND expected = 130) */
