/* Q1095   4 kyu   The busiest workshops
   Inline views and a nested aggregate

   The community center is assigning its biggest hall. If two workshops drew the same crowd, both
   organizers deserve a seat at the planning meeting.

   Use PROC SQL to count check-ins per workshop in work.sl_sign. Keep every workshop tied for the
   highest attendance.
   Return workshop and attendance. Each record is one visit. Calculate the maximum across the group
   counts, even when a tie occurs.

   Output work.sl_result   workshop (text), attendance (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 16   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=16
   Distinguish a query used as a temporary input from a query used to supply a filter condition.
   What is the unit of a row in the intermediate query that supplies the maximum? */

/* Prepared inputs */
DATA work.sl_sign;
  INPUT workshop :$1. badge;
  DATALINES;
A 8
B 3
A 4
C 2
B 7
A 9
B 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   workshop | attendance
   A | 3
   B | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many rows should the intermediate count table contain?
   Run the program and open WORK.SL_RESULT in Libraries. Check that all tied winners
   survive and a change to one visit can create a single winner.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (workshop CHAR(1), attendance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=workshop = 'A' AND attendance = 3) */
/* @assert row_count(work.sl_result, equals=1, where=workshop = 'B' AND attendance = 3) */
