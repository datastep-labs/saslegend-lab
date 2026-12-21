/* Q1063   7 kyu   Count the passengers
   Weighted frequencies

   The coach company sent a minibus to collect a large party because it counted reservations. The
   driver needs a head count at each stop this time.

   Use PROC FREQ on work.sl_coach. Each row describes a booking and riders gives its number of
   passengers.
   Return stop and passengers, the total people heading to each stop. A booking contributes all its
   riders.

   Output work.sl_result   stop (text), passengers (number) */

/* Read first   Joseph J. Guido (2007)
   Guido's Guide to PROC FREQ - A Tutorial for Beginners Using the SAS System
   PDF page 5   https://saslexicon.org/NESUG/2007/ff07.pdf#page=5
   Find how WEIGHT lets one input row stand for several observations. Think about which number now
   measures the size of the sample.
   How many observations should a booking for four people represent? */

/* Prepared inputs */
DATA work.sl_coach;
  INPUT stop :$5. riders;
  DATALINES;
Pond 4
Lake 1
Lake 2
Hill 5
Pond 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   stop | passengers
   Pond | 7
   Lake | 3
   Hill | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many passengers are traveling to Pond?
   Run the program and open WORK.SL_RESULT in Libraries. Check that all passenger totals
   add up to the sum of riders on the bookings.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (stop CHAR(5), passengers num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=stop = 'Pond' AND passengers = 7) */
/* @assert row_count(work.sl_result, equals=1, where=stop = 'Lake' AND passengers = 3) */
/* @assert row_count(work.sl_result, equals=1, where=stop = 'Hill' AND passengers = 5) */
