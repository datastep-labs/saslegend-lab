/* Q1096   6 kyu   A check-in on the same day
   Correlated EXISTS

   A guest checked in twice on one visit and missed another entirely. The lodge needs to know which
   specific reservations were honored.

   Use a correlated PROC SQL subquery to find bookings in work.sl_booking with at least one check-in
   for the same guest on the same day in work.sl_visit.
   Return booking once per qualifying reservation. A check-in on another day is insufficient.
   Repeated check-ins cannot create duplicate bookings.

   Output work.sl_result   booking (number) */

/* Read first   Christianna S. Williams (2011)
   PROC SQL for DATA Step Die-Hards
   PDF page 20   https://saslexicon.org/NESUG/2011/ps05.pdf#page=20
   Find the reference to the outer table inside the nested selection. Ask which part of the result
   must be recomputed for the next row.
   Which outer values should the inner query know for one booking? */

/* Prepared inputs */
DATA work.sl_booking;
  INPUT booking guest :$1. day;
  DATALINES;
11 A 1
12 A 2
13 B 1
14 C 3
;
RUN;

DATA work.sl_visit;
  INPUT guest :$1. day;
  DATALINES;
A 2
A 2
B 1
C 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   booking
   12
   13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many A bookings have matching check-ins?
   Run the program and open WORK.SL_RESULT in Libraries. The check-in list may contain
   two qualifying rows while the booking still appears once.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (booking num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=booking = 12) */
/* @assert row_count(work.sl_result, equals=1, where=booking = 13) */
