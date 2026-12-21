/* Q1130   4 kyu   Best aisle per floor
   Nested loops over a two-dimensional array

   Two stocktaking crews start on different floors. Each wants to tackle the fullest aisle while the
   warehouse is still quiet.

   Each warehouse in work.sl_stock has two floors of three aisles. Columns a1 through a3 contain
   stock on floor 1, and b1 through b3 contain stock on floor 2.
   Use a two-dimensional array to return one row per warehouse and floor with the aisle holding the
   most known stock and its units. Use the smaller aisle number for ties.
   Return warehouse, level (1 or 2), aisle and units. For an empty floor, leave aisle and units
   missing. Zero units is known.

   Output work.sl_result   warehouse (text), level (number), aisle (number), units (number) */

/* Read first   Ronald Cody (1990)
   Working with Arrays
   PDF page 6   https://saslexicon.org/NESUG/1990/NESUG90018.pdf#page=6
   Follow Cody’s table of nested loop iterations. Compare the order in which the first and second
   subscripts change.
   Which values are local to a single pass of the outer loop? */

/* Prepared inputs */
DATA work.sl_stock;
  INPUT warehouse :$2. a1 a2 a3 b1 b2 b3;
  DATALINES;
W1 4 9 9 5 . 3
W2 . . . 0 0 .
W3 7 6 8 . 1 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   warehouse | level | aisle | units
   W1 | 1 | 2 | 9
   W1 | 2 | 1 | 5
   W2 | 1 | . | .
   W2 | 2 | 1 | 0
   W3 | 1 | 3 | 8
   W3 | 2 | 3 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What must be reset when W1 changes from level 1 to level 2?
   Pause after a read. Compare W2’s floors. Only the second has a known winner despite
   zero stock.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (warehouse CHAR(2), level num, aisle num, units num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=warehouse = 'W1' AND level = 1 AND aisle = 2 AND units = 9) */
/* @assert row_count(work.sl_result, equals=1, where=warehouse = 'W1' AND level = 2 AND aisle = 1 AND units = 5) */
/* @assert row_count(work.sl_result, equals=1, where=warehouse = 'W2' AND level = 1 AND aisle = . AND units = .) */
/* @assert row_count(work.sl_result, equals=1, where=warehouse = 'W2' AND level = 2 AND aisle = 1 AND units = 0) */
/* @assert row_count(work.sl_result, equals=1, where=warehouse = 'W3' AND level = 1 AND aisle = 3 AND units = 8) */
/* @assert row_count(work.sl_result, equals=1, where=warehouse = 'W3' AND level = 2 AND aisle = 3 AND units = 2) */
