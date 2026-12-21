/* Q1228   5 kyu   A rainy-day regret
   Minimize the largest missed opportunity

   Nobody agrees on Sunday’s weather probabilities. The organizers ask a different question. How far
   could a booking fall behind the venue they would pick with hindsight?

   Work.sl_stage gives profit in euros in sun, rain or wind. For a venue in a given weather column,
   regret is the highest profit in that column minus the venue’s profit in that column.
   Find each venue’s largest regret across the three columns. Pick the smallest of these worst
   regrets, breaking ties by venue alphabetically. Return venue and regret.

   Output work.sl_result   venue (text), regret (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 16.2. The case and data are original to SASLegend. */

/* Read first   Shahrzad Azizzadeh (2017)
   Using SAS/OR Software to Optimize the Capacity Expansion Plan of a Robust Oil Products
   Distribution Network
   PDF page 3   https://support.sas.com/resources/papers/proceedings17/SAS0681-2017.pdf#page=3
   Look for choices that increase capacity before anyone knows which disruption will occur.
   Does a venue with a loss in one situation always have the largest missed opportunity? */

/* Prepared inputs */
DATA work.sl_stage;
  INPUT venue :$6. sun rain wind;
  DATALINES;
Open 320 -160 60
Tent 230 190 170
Hall 210 210 200
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   venue | regret
   Tent | 90
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What is the open stage’s regret when it rains?
   Run the program and open WORK.SL_RESULT in Libraries. A venue that leads one weather
   column has zero regret there, even if it fares badly elsewhere.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (venue CHAR(6), regret num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=venue = 'Tent' AND regret = 90) */
