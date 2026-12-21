/* Q73   4 kyu   The invisible shift
   Completing category grids

   The night shift is missing from the port report. Did no ships leave, or did the report quietly
   skip a quiet shift?

   Count departures for every combination of an observed port and one of the shifts D, E or N. Each
   input row is one departure.
   Include combinations with no departures, even if a shift never appears in the input. Store
   numeric zero for those counts.

   Output work.sl_result   port (text), shift (text), departures (number) */

/* Read first   Christopher J. Boniface and Janet L. Wysocki (2016)
   You Can Bet On It, The Missing Rows are Preserved with PRELOADFMT and COMPLETETYPES
   PDF page 6   https://support.sas.com/resources/papers/proceedings16/10600-2016.pdf#page=6
   A category missing from the source can still belong to the reporting universe. A displayed zero
   must correspond to an actual output row.
   Which shift is absent everywhere, and how many rows must it add? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT port :$4. shift :$2.;
  DATALINES;
A D
B E
A D
A E
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   port | shift | departures
   A | D | 2
   A | E | 1
   A | N | 0
   B | D | 0
   B | E | 1
   B | N | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_feed in Libraries and compare the rows with the
   expected table. Inspect the SAS log for warnings. A PROC statement cannot be stepped
   through with the DATA step debugger.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (port CHAR(40), shift CHAR(40), departures num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'A' AND shift = 'D' AND departures = 2) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'A' AND shift = 'E' AND departures = 1) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'A' AND shift = 'N' AND departures = 0) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'B' AND shift = 'D' AND departures = 0) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'B' AND shift = 'E' AND departures = 1) */
/* @assert row_count(work.sl_result, equals=1, where=port = 'B' AND shift = 'N' AND departures = 0) */
