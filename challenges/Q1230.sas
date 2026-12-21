/* Q1230   3 kyu   What is the forecast worth?
   Value of perfect information with a rush supplier

   A ferry operator offers an exact passenger count for 36 euros before lunch orders close. Mira has
   promised a sandwich to everyone on board, even if she has to buy extras at the station.

   Work.sl_ferry gives demand and relative weight. Choose one advance order of 0 through 60 whole
   sandwiches at 3 euros each. Sell any surplus for 1 euro each. Buy every missing sandwich at the
   rush price from work.sl_station.
   Minimize weighted mean cost, breaking ties with fewer advance units. With an exact count you
   could instead buy the exact demand in advance at 3 each. Return advance, fixed_cost (best mean
   cost without a count), informed (mean cost with the count before its fee), worth (difference) and
   buy (1 only if worth exceeds 36, else 0).

   Output work.sl_result   advance (number), fixed_cost (number), informed (number), worth (number),
   buy (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 16.4. The case and data are original to SASLegend. */

/* Read first   Robert C. Pratt (2015)
   Using the OPTMODEL Procedure in SAS/OR to Solve Complex Problems
   PDF page 1   https://support.sas.com/resources/papers/proceedings15/SAS1502-2015.pdf#page=1
   Pratt describes models where choices about prices, resources, routes and schedules affect one
   another.
   Which decisions can change after the passengers arrive and which have to be made in advance? */

/* Prepared inputs */
DATA work.sl_ferry;
  INPUT demand weight;
  DATALINES;
20 1
40 2
60 1
;
RUN;

DATA work.sl_station;
  INPUT rush;
  DATALINES;
8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   advance | fixed_cost | informed | worth | buy
   40 | 155 | 120 | 35 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   If Mira orders 40 and 60 passengers arrive, what will all the sandwiches cost?
   Run the program and open WORK.SL_RESULT in Libraries. Calculate the value of the
   information before paying its fee. No forecast can save more than a perfect count.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (advance num, fixed_cost num, informed num, worth num, buy num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=advance = 40 AND fixed_cost = 155 AND informed = 120 AND worth = 35 AND buy = 0) */
