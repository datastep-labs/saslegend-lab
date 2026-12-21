/* Q1124   7 kyu   A playlist in rows
   Conditional OUTPUT inside an array loop

   The radio station has switched from playing albums to scheduling individual tracks. Even the
   silent track has a place in the running order.

   Use an array to turn the three track durations in work.sl_albums into separate rows. Write a row
   for each known duration, including zero.
   Return album, original track number as track and duration as seconds. Keep the original track
   number even if an earlier duration is missing.

   Output work.sl_result   album (text), track (number), seconds (number) */

/* Read first   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   Follow the placement of OUTPUT as the loop steps through a set of related fields.
   How many times can OUTPUT run while processing a single album? */

/* Prepared inputs */
DATA work.sl_albums;
  INPUT album :$3. d1 d2 d3;
  DATALINES;
A 91 . 72
B . 0 43
C . . .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   album | track | seconds
   A | 1 | 91
   A | 3 | 72
   B | 2 | 0
   B | 3 | 43
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which number belongs on the 72-second track?
   Pause after a read. Confirm that album C contributes no rows and album B keeps its
   zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (album CHAR(3), track num, seconds num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=album = 'A' AND track = 1 AND seconds = 91) */
/* @assert row_count(work.sl_result, equals=1, where=album = 'A' AND track = 3 AND seconds = 72) */
/* @assert row_count(work.sl_result, equals=1, where=album = 'B' AND track = 2 AND seconds = 0) */
/* @assert row_count(work.sl_result, equals=1, where=album = 'B' AND track = 3 AND seconds = 43) */
