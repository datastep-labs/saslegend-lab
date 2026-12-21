/* Q1121   8 kyu   Freezer patrol
   Iterating with DIM and checking known values

   The ice cream shop is replacing its oldest freezer. A failed temperature probe could make that
   freezer look colder than it really is.

   Use a DATA step array to visit the four readings t1 through t4 in work.sl_freezer. Count the
   known temperatures strictly below zero for each freezer.
   Return freezer and cold. A missing reading and a zero each contribute nothing.

   Output work.sl_result   freezer (number), cold (number) */

/* Read first   Steve First and Teresa Schudrowitz (2005)
   Arrays Made Easy: An Introduction to Arrays and Array Processing
   PDF page 3   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/242-30.pdf#page=3
   Find the loop whose upper limit comes from DIM. Consider what happens if the list gains another
   field.
   Which fields belong in the array if the identifier is also numeric? */

/* Prepared inputs */
DATA work.sl_freezer;
  INPUT freezer t1 t2 t3 t4;
  DATALINES;
11 -3 0 . 4
12 . . . .
13 -2 -1 -4 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   freezer | cold
   11 | 1
   12 | 0
   13 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many cold readings were recorded at freezer 11?
   Pause after a read. Check that an entirely empty set of readings still produces one
   row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (freezer num, cold num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=freezer = 11 AND cold = 1) */
/* @assert row_count(work.sl_result, equals=1, where=freezer = 12 AND cold = 0) */
/* @assert row_count(work.sl_result, equals=1, where=freezer = 13 AND cold = 3) */
