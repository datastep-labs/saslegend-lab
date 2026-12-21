/* Q1141   6 kyu   Every ticket knows the total
   Two DOW loops for a group total on detail rows

   A fairground is sharing its takings with local charities. Every ticket stub needs to show the
   final takings at the booth that sold it.

   Work.sl_sales is sorted by booth. Use two DOW loops in one DATA step. Compute the booth’s total
   sales in the first pass, then write one row per ticket in the second.
   Return ticket, booth and booth_total. Keep tickets with zero sales and include them in the
   repeated output.

   Output work.sl_result   ticket (number), booth (text), booth_total (number) */

/* Read first   Paul M. Dorfman (2010)
   HOW to DOW
   PDF page 10   https://saslexicon.org/NESUG/2010/hw03.pdf#page=10
   Notice why two occurrences of SET can read the same group in two separate passes. Identify the
   values needed between passes.
   If each SET has its own reading position, which ticket will the second SET read first? */

/* Prepared inputs */
DATA work.sl_sales;
  INPUT booth :$1. ticket amount;
  DATALINES;
A 21 5
A 22 0
A 23 7
B 24 11
C 25 3
C 26 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   ticket | booth | booth_total
   21 | A | 12
   22 | A | 12
   23 | A | 12
   24 | B | 11
   25 | C | 6
   26 | C | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What booth total belongs beside ticket 21?
   Pause after a read. Check that ticket 22 stays in the output despite adding nothing
   to the total.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (ticket num, booth CHAR(1), booth_total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 21 AND booth = 'A' AND booth_total = 12) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 22 AND booth = 'A' AND booth_total = 12) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 23 AND booth = 'A' AND booth_total = 12) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 24 AND booth = 'B' AND booth_total = 11) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 25 AND booth = 'C' AND booth_total = 6) */
/* @assert row_count(work.sl_result, equals=1, where=ticket = 26 AND booth = 'C' AND booth_total = 6) */
