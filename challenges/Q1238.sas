/* Q1238   3 kyu   Replace the cold van
   A lease decision with a four-year horizon

   The cold van has carried its last order. The market can lease a replacement for one, two or three
   years at a time. Next year’s rates are already guaranteed.

   Cover years 1 through 4 with consecutive van leases. Work.sl_leases gives the total price in
   hundreds of euros for each start year and term. Start a new lease when the previous term ends.
   Never leave a gap or rent beyond year 4.
   Minimize total price. On a tie use fewer leases, then the smaller numeric code formed by writing
   the terms in time order. For example, a three-year lease and a one-year lease give 31. Return
   code and total in hundreds of euros.

   Output work.sl_result   code (number), total (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 10.6. The case and data are original to SASLegend. */

/* Read first   Marc-David Cohen (1986)
   SAS/OR Software - A Decision Support System Prototype for Network Problems
   PDF page 3   https://support.sas.com/resources/papers/proceedings-archive/SUGI86/Sugi-11-19%20Cohen.pdf#page=3
   The network example places costs on the links along which the product travels.
   If a lease ends at the start of year 3, which costs still matter when you choose what to do next? */

/* Prepared inputs */
DATA work.sl_leases;
  INPUT start term price;
  DATALINES;
1 1 63
1 2 135
1 3 187
2 1 75
2 2 110
2 3 183
3 1 76
3 2 105
4 1 78
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   code | total
   22 | 240
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   When does the next lease start after a two-year term beginning in year 1?
   Run the program and open WORK.SL_RESULT in Libraries. Compare the cheapest way to
   reach each renewal year, including the number of leases already signed.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (code num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=code = 22 AND total = 240) */
