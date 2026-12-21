/* Q1192   6 kyu   The meter moved
   Signed changes using OUTDIF

   A landlord is checking the meter readings after a tenant moved out. The direction of each
   difference matters when explaining the bill.

   Work.sl_old and work.sl_new contain the same sorted meter IDs. Use PROC COMPARE with ID meter to
   compare their readings.
   Return only changed meters with meter and delta, defined as new reading minus old reading.
   Decreases must be negative. All readings are known.

   Output work.sl_result   meter (number), delta (number) */

/* Read first   Christianna S. Williams (2010)
   PROC COMPARE - Worth Another Look!
   PDF page 23   https://saslexicon.org/NESUG/2010/ff12.pdf#page=23
   Use the _TYPE_ field to distinguish old values, new values and differences. An observation can
   contribute more than one saved row.
   How does the direction of the comparison determine the sign of a saved difference? */

/* Prepared inputs */
DATA work.sl_old;
  INPUT meter reading;
  DATALINES;
11 20
12 8
13 40
14 0
;
RUN;

DATA work.sl_new;
  INPUT meter reading;
  DATALINES;
11 16
12 8
13 47
14 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   meter | delta
   11 | -4
   13 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   What signed difference belongs to meter 11?
   Run the program and open WORK.SL_RESULT in Libraries. Check that unchanged meters
   never create a zero difference row.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (meter num, delta num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=meter = 11 AND delta = -4) */
/* @assert row_count(work.sl_result, equals=1, where=meter = 13 AND delta = 7) */
