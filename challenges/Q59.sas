/* Q59   3 kyu   Time until empty
   Looking ahead across gaps

   The bike team has enough drivers for one early delivery. They want to learn how much warning they
   usually get before the last bike disappears.

   For each positive bike count, find the next strictly later zero at the same station. The input is
   unsorted. Skip missing counts and intervening positive readings.
   Return the original day and the number of calendar days until that zero as wait_days. Keep a
   missing wait if there is no later zero.

   Output work.sl_result   station (text), day (number), wait_days (number) */

/* Read first   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 6   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=6
   Follow a second reading of the same table as it looks ahead. Here the next useful event may be
   several observations away.
   Cody reads a future observation. What if the relevant observation is several rows ahead? */

/* Prepared inputs */
DATA work.sl_snapshots;
  INPUT station :$8. day bikes;
  DATALINES;
A 6 0
B 3 4
A 2 5
C 1 1
A 4 .
B 1 0
A 3 2
A 8 7
C 4 0
A 9 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | day | wait_days
   A | 8 | 1
   A | 3 | 3
   A | 2 | 4
   B | 3 | .
   C | 1 | 3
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
    CREATE TABLE work.sl_result (station CHAR(8), day num, wait_days num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 2 AND wait_days = 4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 3 AND wait_days = 3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 8 AND wait_days = 1) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND day = 3 AND MISSING(wait_days)) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND day = 1 AND wait_days = 3) */
