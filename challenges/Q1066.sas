/* Q1066   7 kyu   A pair of tickets
   Observed two-way frequency cells

   A stadium is moving its ticket readers. Staff need to know which kinds of tickets actually came
   through each gate last night.

   Use PROC FREQ to count the observed combinations of gate and ticket in work.sl_entry.
   Return gate, ticket and count. Leave out combinations that never occur.

   Output work.sl_result   gate (text), ticket (text), count (number) */

/* Read first   Joseph J. Guido (2007)
   Guido's Guide to PROC FREQ - A Tutorial for Beginners Using the SAS System
   PDF page 3   https://saslexicon.org/NESUG/2007/ff07.pdf#page=3
   Follow a two-way request into a table with another dimension. Identify which two variables label
   the rows and columns.
   What does one cell represent when two variables are crossed? */

/* Prepared inputs */
DATA work.sl_entry;
  INPUT gate :$1. ticket :$4.;
  DATALINES;
E Day
E Day
W Eve
E Eve
W Eve
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   gate | ticket | count
   E | Day | 2
   E | Eve | 1
   W | Eve | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many observed combinations are there?
   Run the program and open WORK.SL_RESULT in Libraries. Your counts should cover every
   ticket, with no row for an unused combination.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (gate CHAR(1), ticket CHAR(4), count num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'E' AND ticket = 'Day' AND count = 2) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'E' AND ticket = 'Eve' AND count = 1) */
/* @assert row_count(work.sl_result, equals=1, where=gate = 'W' AND ticket = 'Eve' AND count = 2) */
