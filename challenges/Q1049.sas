/* Q1049   6 kyu   The unassigned parcels
   Missing classification levels

   Some parcels have lost their route labels. They still take up space on the scale, and dispatch
   needs to reserve a van for them.

   Use PROC SUMMARY to count parcels and add kg in work.sl_crates by route. A blank route means
   unassigned and must be a group of its own.
   Return route, parcels and mass. Exclude subtotals. Each row represents one parcel.

   Output work.sl_result   route (text), parcels (number), mass (number) */

/* Read first   Christianna S. Williams (2015)
   PROC SQL for PROC SUMMARY Stalwarts
   PDF page 14   https://support.sas.com/resources/papers/proceedings15/3154-2015.pdf#page=14
   Look for the procedure option that admits a missing class value. Check how a blank group is
   distinguished from a total.
   Does a missing classification value have the same meaning as a missing measurement? */

/* Prepared inputs */
DATA work.sl_crates;
  INPUT route :$2. kg;
  DATALINES;
AL 3
. 5
BR 9
AL 2
. 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   route | parcels | mass
   AL | 2 | 5
   BR | 1 | 9
   (blank) | 2 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What mass belongs to the blank route?
   Run the program and open WORK.SL_RESULT in Libraries. Add the parcel counts across
   the result. They must cover every original input row once.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (route CHAR(2), parcels num, mass num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'AL' AND parcels = 2 AND mass = 5) */
/* @assert row_count(work.sl_result, equals=1, where=route = 'BR' AND parcels = 1 AND mass = 9) */
/* @assert row_count(work.sl_result, equals=1, where=route = '' AND parcels = 2 AND mass = 6) */
