/* Q1092   7 kyu   The permission list
   Membership with an IN subquery

   The harbor office has cleared a few ports for sailings. The cargo clerk needs to release the
   eligible shipments exactly once, even when two permits cover a port.

   Use a PROC SQL subquery to return the shipments in work.sl_ship whose ports have at least one
   open permit in work.sl_permit. An open permit has active equal to 1.
   Return ship and port once per shipment, even when a port has multiple open permits.

   Output work.sl_result   ship (number), port (text) */

/* Read first   Christianna S. Williams (2011)
   PROC SQL for DATA Step Die-Hards
   PDF page 7   https://saslexicon.org/NESUG/2011/ps05.pdf#page=7
   Read the nested selection from the inside outward. Mark the column that is tested against the
   list of qualifying values.
   Can a repeated value in a membership list multiply an outer row? */

/* Prepared inputs */
DATA work.sl_ship;
  INPUT ship port :$1.;
  DATALINES;
11 A
12 B
13 C
14 A
15 D
;
RUN;

DATA work.sl_permit;
  INPUT port :$1. active;
  DATALINES;
A 1
A 1
B 0
D 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   ship | port
   11 | A
   14 | A
   15 | D
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many result rows belong to port A?
   Run the program and open WORK.SL_RESULT in Libraries. Count result rows by shipment,
   even when a port appears repeatedly in the permit list.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (ship num, port CHAR(1));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=ship = 11 AND port = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=ship = 14 AND port = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=ship = 15 AND port = 'D') */
