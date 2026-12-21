/* Q58   4 kyu   The uptime illusion
   Counts and denominators

   A contractor claims that every bike station checked in. The dispatcher points out that some
   messages were empty and one station may have sent nothing at all.

   Report every station on the roster. Count received rows as sent, including rows with no bike
   count.
   Count measured bike values as known and average only those values as avg_bikes. With no
   measurements, leave the mean missing. With no rows, both counts are zero.

   Output work.sl_result   station (text), sent (number), known (number), avg_bikes (number) */

/* Read first   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 5   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=5
   Compare the count of observations with the count of recorded measurements. Work out which
   denominator belongs in a mean.
   How do the number of observations and the number of measurements differ? */

/* Prepared inputs */
DATA work.sl_snapshots;
  INPUT station :$8. day bikes;
  DATALINES;
A 1 4
A 2 .
A 4 8
B 1 .
B 2 .
C 1 0
;
RUN;

DATA work.sl_roster;
  INPUT station :$8.;
  DATALINES;
A
B
C
D
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | sent | known | avg_bikes
   A | 3 | 2 | 6
   B | 2 | 0 | .
   C | 1 | 1 | 0
   D | 0 | 0 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes when station B starts?
   If you use a DATA step, pause after reading the first B row. Compare day and bikes
   with the last A row. Which values belong to the new station?
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (station CHAR(8), sent num, known num, avg_bikes num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND sent = 3 AND known = 2 AND avg_bikes = 6) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND sent = 2 AND known = 0 AND MISSING(avg_bikes)) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND sent = 1 AND known = 1 AND avg_bikes = 0) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'D' AND sent = 0 AND known = 0 AND MISSING(avg_bikes)) */
