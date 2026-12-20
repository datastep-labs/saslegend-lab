/* Q57   5 kyu   One day apart
   Adjacent observations

   Report the change in bikes from the immediately preceding calendar day at each station.
   Output only pairs of known counts exactly one day apart. Keep the later day. The feed is sorted.

   Write work.sl_result with station, day, delta.
   Choose Test or Attempt in SASLegend. */

/* Read first   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 3   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=3
   What is the difference between the previous row and the previous day? */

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
