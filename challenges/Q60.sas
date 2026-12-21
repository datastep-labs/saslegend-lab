/* Q60   1 kyu   The last bike
   Corrections and uninterrupted runs

   A station sent a late correction after the evening report went out. The city is about to publish
   a list of long shortages, and one corrected day could break a streak.

   For each station and day, keep the highest revision, even if its bike count is missing. The input
   is unsorted and revision keys are unique.
   Find the longest stretch of consecutive calendar days with zero bikes. A gap, positive count or
   missing count ends a stretch. On a tie keep the earliest start.
   Return one row per station. Use span 0 and missing start_day when there is no qualifying run.

   Output work.sl_result   station (text), start_day (number), span (number) */

/* Read first   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 4   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=4
   Mark the first observation of each group. Then mark the gaps inside a group and decide how much
   history to keep after each gap.
   What is one observation after corrections? Which boundary resets the current run and which resets
   the record? */

/* Prepared inputs */
DATA work.sl_updates;
  INPUT station :$8. day rev bikes;
  DATALINES;
A 5 1 0
B 1 1 0
A 1 1 0
C 4 1 0
A 2 1 2
B 2 1 0
C 4 2 .
A 4 1 0
B 2 2 4
A 2 2 0
B 4 1 0
B 5 1 0
D 2 1 0
C 3 1 1
B 6 1 0
D 4 1 0
A 3 1 .
D 5 1 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   station | start_day | span
   A | 1 | 2
   B | 4 | 3
   C | . | 0
   D | 4 | 2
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
    CREATE TABLE work.sl_result (station CHAR(8), start_day num, span num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'A' AND start_day = 1 AND span = 2) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'B' AND start_day = 4 AND span = 3) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'C' AND MISSING(start_day) AND span = 0) */
/* @assert row_count(work.sl_result, equals=1, where=station = 'D' AND start_day = 4 AND span = 2) */
