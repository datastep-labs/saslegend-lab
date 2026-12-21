/* Q1119   4 kyu   A shared stretch of track
   Interval overlap with a compound self join

   A model railway club has promised each train its own stretch of track time. Two bookings can meet
   at the handover minute without a collision.

   Use PROC SQL to find overlapping reservations on the same track in work.sl_track. A reservation
   occupies time from start through just before finish. Touching endpoints are allowed.
   Return lo_id, hi_id and minutes for each clash, with the smaller reservation id first. Count only
   minutes shared by both intervals.

   Output work.sl_result   lo_id (number), hi_id (number), minutes (number) */

/* Read first   Zizhong Fan (2004)
   Subsetting SAS Data Set by Using PROC SQL Self-join with Compound Key
   PDF page 3   https://support.sas.com/resources/papers/proceedings/proceedings/sugi29/065-29.pdf#page=3
   Look for the overlapping trips example. Separate the test for the same owner from the
   inequalities that identify an overlap.
   How do the later start and earlier finish determine whether two intervals share time? */

/* Prepared inputs */
DATA work.sl_track;
  INPUT id track :$1. start finish;
  DATALINES;
1 A 0 6
2 A 3 8
3 A 6 9
4 B 3 7
5 A 4 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | minutes
   1 | 2 | 3
   1 | 5 | 1
   2 | 3 | 2
   2 | 5 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Do reservations 1 and 3 clash?
   Run the program and open WORK.SL_RESULT in Libraries. Check a full containment, a
   shared endpoint and a simultaneous booking on another track.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (lo_id num, hi_id num, minutes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 2 AND minutes = 3) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 5 AND minutes = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 3 AND minutes = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 5 AND minutes = 1) */
