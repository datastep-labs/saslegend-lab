/* Q1163   5 kyu   The colors of a run
   GROUPFORMAT with NOTSORTED

   A gauge lights up red or green. A supervisor wants to count uninterrupted stretches of each color
   even when the readings keep changing.

   Use a numeric format on work.sl_gauge. Label values below 10 as Low and values at least 10 as
   High. Every value is known.
   Use BY processing with GROUPFORMAT and NOTSORTED to summarize consecutive runs of the same label
   in input order. Return first_tick, band and ticks for each run. A label that returns later starts
   a new run.

   Output work.sl_result   first_tick (number), band (text), ticks (number) */

/* Read first   Karuna Samudral and Gregory M. Giddings (2006)
   By's Notsorted Option
   PDF page 3   https://saslexicon.org/NESUG/2006/po14.pdf#page=3
   Find the definition of a contiguous group. Consider when grouping by a formatted label changes
   where a boundary falls.
   When can two different raw numbers belong to a single BY group? */

/* Prepared inputs */
DATA work.sl_gauge;
  INPUT tick reading;
  DATALINES;
1 8
2 9
3 10
4 14
5 9
6 11
7 12
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   first_tick | band | ticks
   1 | Low | 2
   3 | High | 2
   5 | Low | 1
   6 | High | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Where does the second Low run begin?
   Pause after a read. Check that the two separate Low runs are not joined across the
   High readings.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (first_tick num, band CHAR(4), ticks num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=first_tick = 1 AND band = 'Low' AND ticks = 2) */
/* @assert row_count(work.sl_result, equals=1, where=first_tick = 3 AND band = 'High' AND ticks = 2) */
/* @assert row_count(work.sl_result, equals=1, where=first_tick = 5 AND band = 'Low' AND ticks = 1) */
/* @assert row_count(work.sl_result, equals=1, where=first_tick = 6 AND band = 'High' AND ticks = 2) */
