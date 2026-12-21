/* Q1026   8 kyu   The ferry queue
   Ascending keys and OUT=

   Fog has lifted at the river crossing. The ferryman promised the skippers he would wave them
   aboard in the order they reached the dock.

   Use PROC SORT on work.sl_ferry to put the earliest arrival first. Each arrival minute is unique.
   Return boat and place, starting at 1 for the first boat. Keep the input table intact.

   Output work.sl_result   boat (text), place (number) */

/* Read first   Steven J. First (2010)
   A Different View of PROC SORT
   PDF page 5   https://saslexicon.org/MWSUG/2010/MWSUG-2010-158.pdf#page=5
   Find what happens to the input when a separate output table is named. Notice which direction is
   the default.
   At what point does a row number describe the queue? */

/* Prepared inputs */
DATA work.sl_ferry;
  INPUT boat :$6. minute;
  DATALINES;
Pine 12
Ash 4
Reed 21
Oak 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   boat | place
   Ash | 1
   Oak | 2
   Pine | 3
   Reed | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which boat gets place 2?
   Run the program and open WORK.SL_RESULT in Libraries. Check that the earliest boat
   receives 1 even when it came from a later input row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (boat CHAR(6), place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=boat = 'Ash' AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=boat = 'Oak' AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=boat = 'Pine' AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=boat = 'Reed' AND place = 4) */
