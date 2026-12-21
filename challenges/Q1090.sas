/* Q1090   4 kyu   A count for the quiet routes
   Pre-aggregation before a left join

   A rural bus route is under review. The board needs to see every route with no completed service,
   even if a trip was penciled into the log.

   Use PROC SQL to count completed trips in work.sl_trip for every planned route in work.sl_route. A
   trip is complete when done is 1. Count each trip number once per route, even with repeated
   completion messages.
   Return route and completed, using zero for no completed trips. Exclude routes outside the plan.

   Output work.sl_result   route (text), completed (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 23   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=23
   Find the grouped query on the right of a left join. Follow how the author supplies a count when
   no matching group exists.
   If you summarize first, how many rows should the matching table have per active route? */

/* Prepared inputs */
DATA work.sl_route;
  INPUT route :$1.;
  DATALINES;
A
B
C
D
;
RUN;

DATA work.sl_trip;
  INPUT route :$1. trip done;
  DATALINES;
A 7 1
A 7 1
B 2 0
A 9 1
D 7 1
X 4 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   route | completed
   A | 2
   B | 0
   C | 0
   D | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What count does route A receive?
   Run the program and open WORK.SL_RESULT in Libraries. Check both kinds of zero and
   allow the same trip number on a different route.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (route CHAR(1), completed num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'A' AND completed = 2) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'B' AND completed = 0) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'C' AND completed = 0) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'D' AND completed = 1) */
