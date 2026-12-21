/* Q1060   5 kyu   Rooms on the roster
   CLASSDATA= and EXCLUSIVE

   The council is thinking of closing a meeting room. A report that leaves unused rooms off the page
   will make the decision impossible.

   Use PROC MEANS to summarize bookings in work.sl_book for the rooms listed in work.sl_rooms.
   Include every listed room even if it has no records. Ignore unlisted rooms.
   Return room, sessions and total. Count records as sessions. Leave total missing for rooms with no
   records and retain genuine zero totals.

   Output work.sl_result   room (text), sessions (number), total (number) */

/* Read first   Andrew H. Karp (2007)
   Getting the Most from PROC MEANS
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/236-2007.pdf#page=7
   Locate CLASSDATA= and EXCLUSIVE. Follow how an external list of valid class levels changes the
   output.
   Which table determines the complete set of output keys? */

/* Prepared inputs */
DATA work.sl_book;
  INPUT room :$1. seats;
  DATALINES;
A 4
C 0
A 3
Z 9
;
RUN;

DATA work.sl_rooms;
  INPUT room :$1.;
  DATALINES;
A
B
C
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   room | sessions | total
   A | 2 | 7
   B | 0 | .
   C | 1 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which room should have zero sessions?
   Run the program and open WORK.SL_RESULT in Libraries. There must be exactly three
   rooms, including the empty one and excluding the unlisted one.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (room CHAR(1), sessions num, total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=room = 'A' AND sessions = 2 AND total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=room = 'B' AND sessions = 0 AND total = .) */
/* @assert row_count(work.sl_result, equals=1, where=room = 'C' AND sessions = 1 AND total = 0) */
