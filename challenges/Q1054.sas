/* Q1054   5 kyu   Courier of the hour
   Carrying identifiers with MAXID and MINID

   Each dispatch hub has a coaching hour tomorrow. The fastest courier will walk the route with the
   colleague who took the longest.

   Use PROC SUMMARY on work.sl_laps to find the fastest and slowest courier at each hub. A shorter
   time is faster. Times within a hub are distinct.
   Return hub, fastest and slowest, using courier names. Include hubs with only one courier.

   Output work.sl_result   hub (text), fastest (text), slowest (text) */

/* Read first   Susmita Pattnaik (2012)
   Proc Summary Options Beyond The Basics
   PDF page 7   https://saslexicon.org/SESUG/2012/BB-12.pdf#page=7
   Find the example that returns a name alongside an extreme measurement. Identify which variable
   controls the selection and which one is copied.
   Which field selects the record and which field should travel with it? */

/* Prepared inputs */
DATA work.sl_laps;
  INPUT hub :$1. courier :$6. mins;
  DATALINES;
A Mira 12
B Paz 15
A Tess 8
A Arun 11
B Jo 9
C Quin 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   hub | fastest | slowest
   A | Tess | Mira
   B | Jo | Paz
   C | Quin | Quin
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Who is fastest at hub A?
   Run the program and open WORK.SL_RESULT in Libraries. Check the one-person hub. Its
   two names should be identical.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (hub CHAR(1), fastest CHAR(6), slowest CHAR(6));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=hub = 'A' AND fastest = 'Tess' AND slowest = 'Mira') */
/* @assert row_count(work.sl_result, equals=1, where=hub = 'B' AND fastest = 'Jo' AND slowest = 'Paz') */
/* @assert row_count(work.sl_result, equals=1, where=hub = 'C' AND fastest = 'Quin' AND slowest = 'Quin') */
