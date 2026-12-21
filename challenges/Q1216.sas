/* Q1216   7 kyu   One crate over the limit
   Transport cost in complete trips

   Three drivers have quoted to move a fruit order from the quay. The smallest truck looks cheap,
   but even one crate left on the dock means another round trip.

   Choose one driver from work.sl_trucks for the load in work.sl_fruit. For each round trip pay km
   times rate plus toll, in euros. Each trip can carry at most capacity crates.
   Move the entire load in the fewest trips for that driver. Choose the lowest total cost, then
   fewer trips, then driver alphabetically. Return driver, trips and cost.

   Output work.sl_result   driver (text), trips (number), cost (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 6.2. The case and data are original to SASLegend. */

/* Read first   Jack Hudson, Jr. and Ginner Weatherby (1987)
   Utilization of SAS Software to Solve Transportation Problems
   PDF page 3   https://support.sas.com/resources/papers/proceedings-archive/SUGI87/Sugi-12-52%20Hudson%20Weatherby.pdf#page=3
   See how the authors bring mileage and operating costs into a transportation calculation.
   Why does a cost per kilometer tell only part of the driver’s story? */

/* Prepared inputs */
DATA work.sl_trucks;
  INPUT driver :$6. capacity km rate toll;
  DATALINES;
Ari 20 7 2 1
Jo 30 8 3 2
Mae 18 10 1 4
;
RUN;

DATA work.sl_fruit;
  INPUT crates;
  DATALINES;
54
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   driver | trips | cost
   Mae | 3 | 42
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many round trips would Jo need for 54 crates?
   Run the program and open WORK.SL_RESULT in Libraries. Make sure the toll is charged
   even when the last load is only partly full.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (driver CHAR(6), trips num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=driver = 'Mae' AND trips = 3 AND cost = 42) */
