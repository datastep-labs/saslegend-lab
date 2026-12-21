/* Q1088   6 kyu   A studio with no confirmation
   Restrictions inside ON versus WHERE

   A tentative booking can sit in the calendar for weeks. The studio manager needs to know which
   rooms still lack a confirmed recording session.

   Use PROC SQL to list every studio in work.sl_studios with its confirmed slot from work.sl_slots.
   Only records with ok equal to 1 can match. Each studio has at most one confirmed slot.
   Return studio and slot. Leave slot missing for both an empty schedule and a schedule with only
   canceled bookings.

   Output work.sl_result   studio (text), slot (number) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 22   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=22
   Trace the rows that survive only because the join preserves the left input. Consider how a filter
   on the right table affects them.
   When should an unconfirmed record be excluded so the studio can still appear? */

/* Prepared inputs */
DATA work.sl_studios;
  INPUT studio :$1.;
  DATALINES;
A
B
C
D
;
RUN;

DATA work.sl_slots;
  INPUT studio :$1. slot ok;
  DATALINES;
A 9 0
A 11 1
B 8 0
D 6 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   studio | slot
   A | 11
   B | .
   C | .
   D | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which two studios need missing slots?
   Run the program and open WORK.SL_RESULT in Libraries. A studio with a canceled
   booking and one without bookings should both still have a row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (studio CHAR(1), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=studio = 'A' AND slot = 11) */
/* @assert row_count(work.sl_result, equals=1, where=studio = 'B' AND slot = .) */
/* @assert row_count(work.sl_result, equals=1, where=studio = 'C' AND slot = .) */
/* @assert row_count(work.sl_result, equals=1, where=studio = 'D' AND slot = 6) */
