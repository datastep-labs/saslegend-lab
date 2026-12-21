/* Q1087   7 kyu   The station register
   RIGHT JOIN and missing measurements

   The control room can see numbers from a station that has been retired. Meanwhile, one of the
   stations still on duty has fallen silent.

   Use PROC SQL with work.sl_power on the left and work.sl_register on the right. Show every
   registered station and its reading, if available.
   Return station and watts. Preserve a measured zero. Leave an absent measurement missing.

   Output work.sl_result   station (text), watts (number) */

/* Read first   Kirk Paul Lafler and Charu Shankar (2017)
   One-to-One, One-to-Many, and Many-to-Many Joins Using PROC SQL
   PDF page 10   https://saslexicon.org/WUSS/2017/2017-124_Final_Paper_PDF.pdf#page=10
   Turn the join around mentally. Decide which table has all its rows retained in a right join.
   Which side must be preserved if the readings are written first? */

/* Prepared inputs */
DATA work.sl_power;
  INPUT station :$1. watts;
  DATALINES;
A 0
C 8
X 4
;
RUN;

DATA work.sl_register;
  INPUT station :$1.;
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
   station | watts
   A | 0
   B | .
   C | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which registered station needs a missing reading?
   Run the program and open WORK.SL_RESULT in Libraries. Check whether the station label
   survives when there is no corresponding power record.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (station CHAR(1), watts num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND watts = 0) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND watts = .) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND watts = 8) */
