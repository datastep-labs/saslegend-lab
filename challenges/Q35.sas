/* Q35   5 kyu   Yesterday at the station
   LAG queues

   A technician sees a sudden temperature jump at every station change. The instruments may be fine.
   The report might be comparing two different places.

   The readings are ordered by station and tick. For each row, subtract the previous temperature at
   that station from the current temperature.
   Return missing delta for the first reading at every station.

   Output work.sl_result   station (text), tick (number), delta (number) */

/* Read first   Joshua M. Horstman (2024)
   Advanced DATA Step Look-Back and Look-Ahead Techniques
   PDF page 2   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-199.pdf#page=2
   Trace a look-back calculation across a group boundary. The first reading of a new group has no
   predecessor within that group.
   When does the queue receive its next value? */

/* Prepared inputs */
DATA work.sl_temps;
  INPUT station :$3. tick temp;
  DATALINES;
A 1 11
A 2 15
A 3 12
B 1 7
B 2 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | tick | delta
   A | 1 | .
   A | 2 | 4
   A | 3 | -3
   B | 1 | .
   B | 2 | -1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_temps?
   If you use a DATA step, stop just after reading the first observation. Watch station,
   tick, temp as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=station tick delta);
  SET work.sl_temps;
  LENGTH delta 8;
  CALL MISSING(delta);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND tick = 1 AND MISSING(delta)) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND tick = 2 AND delta = 4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND tick = 3 AND delta = -3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND tick = 1 AND MISSING(delta)) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND tick = 2 AND delta = -1) */
