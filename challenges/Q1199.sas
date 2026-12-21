/* Q1199   5 kyu   Where the routes meet
   PROC TABULATE at the intersection of two classes

   The railway is hiring loaders. The yard managers want to see how many boxes arrive on each shift
   before they agree to a staffing plan.

   Use PROC TABULATE with work.sl_loads. Put yard on the row dimension and shift on the column
   dimension. Total the boxes for each observed yard and shift combination.
   From the saved table return yard, shift and total. Omit unobserved combinations. Keep an observed
   cell even when its total is zero.

   Output work.sl_result   yard (text), shift (text), total (number) */

/* Read first   Arthur L. Carpenter (2011)
   PROC TABULATE: A Getting Started Tutorial
   PDF page 3   https://saslexicon.org/SUGI_SGF/2011/260-2011.pdf#page=3
   Sketch a nested table from the TABLE statement. Identify which class variables locate each
   observation’s cell.
   Which two class values locate the cell that receives each contribution? */

/* Prepared inputs */
DATA work.sl_loads;
  INPUT yard :$1. shift :$1. boxes;
  DATALINES;
A D 2
B N 8
A D 5
A N 0
C D 4
B N 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   yard | shift | total
   A | D | 7
   A | N | 0
   B | N | 9
   C | D | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Why should A’s night cell be present while B’s day cell is absent?
   Run the program and open WORK.SL_RESULT in Libraries. Confirm that six input records
   collapse into four observed cells.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (yard CHAR(1), shift CHAR(1), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=yard = 'A' AND shift = 'D' AND total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=yard = 'A' AND shift = 'N' AND total = 0) */
/* @assert row_count(work.sl_result, equals=1, where=yard = 'B' AND shift = 'N' AND total = 9) */
/* @assert row_count(work.sl_result, equals=1, where=yard = 'C' AND shift = 'D' AND total = 4) */
