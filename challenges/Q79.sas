/* Q79   3 kyu   Keep the winning packet
   Duplicate detection by record position

   A remote sensor resends a packet after losing its connection. Two copies have the same revision
   number, leaving the collector to decide which physical record to keep.

   For each sensor and tick, retain the highest revision. If two rows share that revision, take the
   earliest physical input row.
   Return the winning fields and the original one-based row number as rid. Preserve the source
   table.

   Output work.sl_result   sensor (text), tick (number), rev (number), value (number), rid (number) */

/* Read first   Paul M. Dorfman (2018)
   Efficient Elimination of Duplicate Data Using the MODIFY Statement
   PDF page 4   https://saslexicon.org/SUGI_SGF/2018/2426-2018.pdf#page=4
   Deciding which records lose a tie can be separated from moving their full payload. Carry a row
   identifier through the decision.
   If two packets share the highest revision, which original row survives? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT sensor :$4. tick rev value;
  DATALINES;
B 1 2 8
A 1 1 3
A 1 4 5
B 1 2 9
A 1 4 7
A 2 1 0
B 2 3 6
B 2 2 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   sensor | tick | rev | value | rid
   B | 1 | 2 | 8 | 1
   A | 1 | 4 | 5 | 3
   A | 2 | 1 | 0 | 6
   B | 2 | 3 | 6 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch sensor,
   tick, rev as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (sensor CHAR(40), tick num, rev num, value num, rid num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'B' AND tick = 1 AND rev = 2 AND value = 8 AND rid = 1) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND tick = 1 AND rev = 4 AND value = 5 AND rid = 3) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'A' AND tick = 2 AND rev = 1 AND value = 0 AND rid = 6) */
/* @assert row_count(work.sl_result, equals=1, where=sensor = 'B' AND tick = 2 AND rev = 3 AND value = 6 AND rid = 7) */
