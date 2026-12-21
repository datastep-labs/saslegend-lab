/* Q1209   5 kyu   How much ice is enough?
   A service target from recorded demand

   The fishers will keep buying ice at the quay if the stand can fill every order on at least three
   mornings out of four. A larger freezer costs more.

   Use the eight mornings in work.sl_mornings as equally likely examples. Start each morning with
   the same whole number of bags and make no deliveries. A morning counts as covered if all demand
   is filled.
   Find the smallest stock that would cover at least 75% of mornings. Return stock, covered (number
   of mornings) and missed (total bags short across all mornings).

   Output work.sl_result   stock (number), covered (number), missed (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 19.2. The case and data are original to SASLegend. */

/* Read first   Patrick Cardamone and David Brauer (1987)
   A SAS/ETS Software Forecasting and Inventory Planning System
   PDF page 4   https://support.sas.com/resources/papers/proceedings-archive/SUGI87/Sugi-12-54%20Cardamone%20Brauer.pdf#page=4
   Look at the connection between a service goal and the extra inventory held to protect it.
   What is the difference between covering a whole morning and filling a large share of individual
   orders? */

/* Prepared inputs */
DATA work.sl_mornings;
  INPUT day demand;
  DATALINES;
1 11
2 17
3 14
4 19
5 10
6 17
7 24
8 16
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   stock | covered | missed
   17 | 6 | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many of the eight mornings must have no shortage?
   Run the program and open WORK.SL_RESULT in Libraries. Count covered mornings
   separately from bags left unsold or orders turned away.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (stock num, covered num, missed num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=stock = 17 AND covered = 6 AND missed = 9) */
