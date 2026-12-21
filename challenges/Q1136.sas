/* Q1136   7 kyu   A tray at a time
   One DOW iteration per BY group

   The bakery dispatches each tray as soon as the last package goes on it. Some packages are empty
   samples and still occupy a place on the tray.

   The input work.sl_trays is sorted by tray. Each row is a package, including rows where pieces is
   zero. Put the SET statement inside a DO UNTIL loop that reads one whole tray.
   Return one row per tray with tray, packages (number of rows) and pieces_total (sum of pieces).
   Each tray must start with fresh counters.

   Output work.sl_result   tray (text), packages (number), pieces_total (number) */

/* Read first   Paul M. Dorfman (2012)
   Through the DoW-Loop, One Statement at a Time
   PDF page 2   https://saslexicon.org/SESUG/2012/BB-07.pdf#page=2
   Separate the instructions that run before a group, once per record and after a group. Look for
   the SET inside the loop.
   Which calculation belongs inside the loop and which action belongs after it? */

/* Prepared inputs */
DATA work.sl_trays;
  INPUT tray :$1. pieces;
  DATALINES;
A 4
A 0
A 3
B 8
C 1
C 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   tray | packages | pieces_total
   A | 3 | 7
   B | 1 | 8
   C | 2 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   How many packages travel on tray A?
   Pause after a read. Test a one-row group. Its only row must be counted before the
   loop ends.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (tray CHAR(1), packages num, pieces_total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=tray = 'A' AND packages = 3 AND pieces_total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=tray = 'B' AND packages = 1 AND pieces_total = 8) */
/* @assert row_count(work.sl_result, equals=1, where=tray = 'C' AND packages = 2 AND pieces_total = 2) */
