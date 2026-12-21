/* Q1082   6 kyu   The two-part key
   Joining on more than one field

   A passenger took the same ride at breakfast and after work. Two fares appear on the statement,
   and the dispatcher needs to explain the difference.

   Use PROC SQL to find the rate for each ride in work.sl_rides. The lookup in work.sl_rates depends
   on both zone and period.
   Return ride and fare for matching rides only. Each matching pair has one rate.

   Output work.sl_result   ride (number), fare (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 18   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=18
   Look at how aliases resolve overlapping column names. A matching rule can compare more than one
   pair of fields.
   What happens to the number of matches if only the zone is checked? */

/* Prepared inputs */
DATA work.sl_rides;
  INPUT ride zone :$1. period :$2.;
  DATALINES;
1 A AM
2 B AM
3 A PM
4 B PM
;
RUN;

DATA work.sl_rates;
  INPUT zone :$1. period :$2. fare;
  DATALINES;
A PM 8
B AM 6
A AM 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   ride | fare
   1 | 5
   2 | 6
   3 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rate belongs to ride 1?
   Run the program and open WORK.SL_RESULT in Libraries. Ride 4 has a known zone and
   known period but no rate for their combination.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (ride num, fare num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=ride = 1 AND fare = 5) */
/* @assert row_count(work.sl_result, equals=1, where=ride = 2 AND fare = 6) */
/* @assert row_count(work.sl_result, equals=1, where=ride = 3 AND fare = 8) */
