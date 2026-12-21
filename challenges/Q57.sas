/* Q57   5 kyu   One day apart
   Adjacent observations

   The dispatcher spots what looks like a huge overnight jump in bikes. A weekend gap in the feed
   could turn two days of movement into one.

   For each station, compare a known bike count with the known count from exactly one calendar day
   earlier. The input is sorted by station and day.
   Return the later day and its count minus the earlier count as delta. Omit pairs with a gap or a
   missing measurement.

   Output work.sl_result   station (text), day (number), delta (number) */

/* Read first   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 4   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=4
   Draw the queue before and after each observation. Notice how skipping a function call changes
   what will be available on the following row.
   Which rows must advance the queue before you decide whether the dates are consecutive? */

/* Prepared inputs */
DATA work.sl_snapshots;
  INPUT station :$8. day bikes;
  DATALINES;
A 1 4
A 2 .
A 4 7
A 5 5
B 1 .
B 3 2
C 2 0
C 3 3
C 4 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | day | delta
   A | 5 | -2
   C | 3 | 3
   C | 4 | 0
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
    CREATE TABLE work.sl_result (station CHAR(8), day num, delta num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 5 AND delta = -2) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND day = 3 AND delta = 3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND day = 4 AND delta = 0) */
