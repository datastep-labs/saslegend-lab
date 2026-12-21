/* Q1045   4 kyu   Crossing the two axes
   Two passes with PROC TRANSPOSE

   The morning team says a depot is short of stock. The afternoon team disagrees. A planner needs
   both periods on the same dispatch sheet.

   Use PROC TRANSPOSE twice to put each depot in work.sl_flow on one row. Combine measurement and
   period with an underscore to form the column names.
   Return depot, arrivals_am, departures_am, arrivals_pm and departures_pm. Periods can arrive in
   either order. The input is grouped by depot.

   Output work.sl_result   depot (text), arrivals_am (number), departures_am (number), arrivals_pm
   (number), departures_pm (number) */

/* Read first   Douglas Zirbel (2017)
   The PROC TRANSPOSE Cookbook
   PDF page 6   https://saslexicon.org/MWSUG/2017/MWSUG-2017-TT07.pdf#page=6
   Follow the two ID fields into a composite column name. Look for the character that separates
   them.
   What would a useful intermediate row contain if both a column name and a period are needed for
   the final heading? */

/* Prepared inputs */
DATA work.sl_flow;
  INPUT depot :$1. period :$2. arrivals departures;
  DATALINES;
A pm 8 3
A am 4 5
B am 7 2
B pm 2 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   depot | arrivals_am | departures_am | arrivals_pm | departures_pm
   A | 4 | 5 | 8 | 3
   B | 7 | 2 | 2 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many measurement records are needed in the intermediate table for A?
   Run the program and open WORK.SL_RESULT in Libraries. Count the possible combinations
   of metric and period before building the second table.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (depot CHAR(1), arrivals_am num, departures_am num, arrivals_pm num, departures_pm num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'A' AND arrivals_am = 4 AND departures_am = 5 AND arrivals_pm = 8 AND departures_pm = 3) */
/* @assert row_count(work.sl_result, equals=1, where=depot = 'B' AND arrivals_am = 7 AND departures_am = 2 AND arrivals_pm = 2 AND departures_pm = 6) */
