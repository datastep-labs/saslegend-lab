/* Q1034   6 kyu   Both sides of a collision
   All duplicate keys with NOUNIQUEKEY

   Two music teachers have arrived with keys to the same room. The caretaker needs to call everyone
   involved before the next lesson.

   Use PROC SORT to investigate room clashes in work.sl_reserve. A clash occurs when a room and slot
   were booked at least twice.
   Return every booking in a clash, including the first. Keep booking, room and slot.

   Output work.sl_result   booking (number), room (text), slot (number) */

/* Read first   Derek Morgan (2024)
   PROC SORT (then and) NOW
   PDF page 9   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-144.pdf#page=9
   Trace both output destinations. See where the first record goes when its key occurs more than
   once.
   What distinguishes every member of a repeated group from the rows left over after picking a
   winner? */

/* Prepared inputs */
DATA work.sl_reserve;
  INPUT booking room :$4. slot;
  DATALINES;
11 Pine 1
12 Oak 1
13 Pine 1
14 Pine 2
15 Oak 1
16 Elm 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   booking | room | slot
   11 | Pine | 1
   13 | Pine | 1
   12 | Oak | 1
   15 | Oak | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many Pine bookings are in a clash?
   Run the program and open WORK.SL_RESULT in Libraries. A repeated pair contributes
   every booking in that pair to the result.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (booking num, room CHAR(4), slot num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=booking = 11 AND room = 'Pine' AND slot = 1) */
/* @assert row_count(work.sl_result, equals=1, where=booking = 13 AND room = 'Pine' AND slot = 1) */
/* @assert row_count(work.sl_result, equals=1, where=booking = 12 AND room = 'Oak' AND slot = 1) */
/* @assert row_count(work.sl_result, equals=1, where=booking = 15 AND room = 'Oak' AND slot = 1) */
