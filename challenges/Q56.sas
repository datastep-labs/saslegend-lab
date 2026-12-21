/* Q56   6 kyu   The silent dock
   Carry a reading forward

   At dawn the bike dispatcher finds a silent dock on the city map. Sending a van to every silent
   station would leave no vans for the ones that are actually empty.

   The bike counts are sorted by station and day. Fill a missing count from that station’s most
   recent known reading.
   Keep a leading gap missing and treat zero as a real reading. Return one row per supplied
   observation without inventing days.

   Output work.sl_result   station (text), day (number), filled (number) */

/* Read first   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 2   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=2
   Trace one subject in time order. Identify the value carried forward and decide when a new group
   must forget the old history.
   What information can safely survive a change of station? */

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
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | day | filled
   A | 1 | 4
   A | 2 | 4
   A | 4 | 7
   A | 5 | 5
   B | 1 | .
   B | 3 | 2
   C | 2 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What crosses the boundary between stations?
   Pause on the first observation where station = 'B'. Watch bikes, FIRST.station and
   your carried value. Step until the whole conditional statement finishes. Does
   anything still belong to A?
   Optional pause: add this on its own line after reading a row and before handling the
   new station.
   %pry(when=station = 'B')
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (station CHAR(8), day num, filled num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 1 AND filled = 4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 2 AND filled = 4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 4 AND filled = 7) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND day = 5 AND filled = 5) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND day = 1 AND MISSING(filled)) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND day = 3 AND filled = 2) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND day = 2 AND filled = 0) */
