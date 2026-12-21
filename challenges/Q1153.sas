/* Q1153   6 kyu   Inspect every third parcel
   Systematic sampling with a fixed start

   The inspection team has enough time to open a third of today’s parcels. A drawn ticket fixes
   where the sample starts on the belt.

   The inspection line begins at observation 2 in work.sl_line and samples every third observation
   from there. Use POINT= for direct access and NOBS= for the upper bound.
   Return source_row (physical observation number) and parcel. Use valid positions only. Write the
   selected rows explicitly and STOP after the loop.

   Output work.sl_result   source_row (number), parcel (text) */

/* Read first   Jingren Shi and Shiling Zhang (1999)
   Tips about Using Data Step Option Point access
   PDF page 2   https://saslexicon.org/MWSUG/1999/paper08.pdf#page=2
   Compare reading the last observation with taking a systematic sample. Trace how the starting
   position and interval select records.
   Where does the starting position enter the pattern of selected rows? */

/* Prepared inputs */
DATA work.sl_line;
  INPUT parcel :$2.;
  DATALINES;
R4
A7
T1
Y8
F5
G2
B9
A1
N3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   source_row | parcel
   2 | A7
   5 | F5
   8 | A1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which parcel is inspected second?
   Trace the requested observation number before each direct read. Confirm that the
   physical position appears as a normal output field, including row 8.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (source_row num, parcel CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=source_row = 2 AND parcel = 'A7') */
/* @assert row_count(work.sl_result, equals=1, where=source_row = 5 AND parcel = 'F5') */
/* @assert row_count(work.sl_result, equals=1, where=source_row = 8 AND parcel = 'A1') */
