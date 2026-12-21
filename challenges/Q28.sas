/* Q28   5 kyu   Stuck on repeat
   Macro loops and SCAN

   The community radio host has lost her running order. The titles are still in the database, and
   the same announcement needs to work for tomorrow’s playlist too.

   Complete the playlist macro. Read the one-word titles in ascending slot order into a
   space-separated macro variable.
   Use a macro loop to write one row per position, starting at 1. Keep repeated titles.

   Output work.sl_playlist   position (number), track (text) */

/* Read first   Joshua M. Horstman (2020)
   Using SAS Macro Variable Lists to Create Dynamic Data-Driven Programs
   PDF page 6   https://support.sas.com/resources/papers/proceedings20/4679-2020.pdf#page=6
   Look for where the ordering of a generated list is established. Compare the number of source rows
   with the number of list elements.
   Which clause controls the order of the names in a generated list? */

/* Prepared inputs */
DATA work.sl_tracks;
  INPUT slot title :$32.;
  DATALINES;
1 Blue
2 Gold
3 Blue
4 Red
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_playlist;
QUIT;

/* Expected output
   work.sl_playlist
   position | track
   1 | Blue
   2 | Gold
   3 | Blue
   4 | Red
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Inspect the assembled list before the first repeat. Does its order match the input?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO playlist(data=work.sl_tracks);
  /* Your code here */
%MEND playlist;

/* Test runner */
%playlist()

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_playlist)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_playlist (position num, track CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_playlist, equals=4) */
/* @assert row_count(work.sl_playlist, equals=1, where=position = 1 AND track = 'Blue') */
/* @assert row_count(work.sl_playlist, equals=1, where=position = 2 AND track = 'Gold') */
/* @assert row_count(work.sl_playlist, equals=1, where=position = 3 AND track = 'Blue') */
/* @assert row_count(work.sl_playlist, equals=1, where=position = 4 AND track = 'Red') */
