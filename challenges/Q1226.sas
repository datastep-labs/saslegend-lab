/* Q1226   7 kyu   A Sunday under canvas
   Expected profit with unequal probabilities

   The Sunday concert has three possible venues. The outdoor stage can earn the most on a good day,
   but the musicians still have to be paid if it rains.

   Each venue in work.sl_concert lists its profit in euros under sun and rain. Three Sundays in four
   are expected to be sunny and one in four rainy. The venue must be booked before the forecast
   arrives.
   Choose the highest expected profit, breaking ties alphabetically by venue. Return venue and
   expected in euros. Do not round.

   Output work.sl_result   venue (text), expected (number) */

/* Harbor Market   Inspired by Harvey M. Wagner, Principles of Operations Research,
   section 16.2. The case and data are original to SASLegend. */

/* Read first   Richard H. Fleming (1993)
   MONTE-A Risk Analysis Program
   PDF page 1   https://support.sas.com/resources/papers/proceedings-archive/SUGI93/Sugi-93-90%20Fleming.pdf#page=1
   Fleming weighs the quality of service against operating expenses when outcomes are uncertain.
   What price does the outdoor stage pay for a day of rain? */

/* Prepared inputs */
DATA work.sl_concert;
  INPUT venue :$6. sun rain;
  DATALINES;
Open 320 -160
Tent 230 190
Hall 210 210
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   venue | expected
   Tent | 220
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How does a rainy Sunday at the open stage contribute to its expected profit?
   Run the program and open WORK.SL_RESULT in Libraries. Verify that the expected profit
   for a venue lies between its two possible profits.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (venue CHAR(6), expected num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=1) */
/* @assert row_count(work.sl_result, equals=1, where=venue = 'Tent' AND expected = 220) */
