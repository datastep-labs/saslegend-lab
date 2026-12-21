/* Q13   5 kyu   A dozen months
   Arrays and indexing

   A bookshop’s annual ledger has a column for every month. The owner remembers a month with no
   sales and another when nobody filled in the book.

   Turn each shop’s monthly columns into rows. For each recorded month, return its number from 1 to
   12 and its units.
   Skip missing months and keep months with zero sales.

   Output work.sl_result   shop (text), month_no (number), units (number) */

/* Read first   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   Watch a single observation expand into several output rows. Pay attention to which values change
   on successive loop iterations.
   Which months deserve an output row? */

/* Prepared inputs */
DATA work.sl_yearly;
  INPUT shop :$4. m1 m2 m3 m4 m5 m6 m7 m8 m9 m10 m11 m12;
  DATALINES;
A 8 . 0 . . . . . . . . 6
B . 3 . . . . . . . . . 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   shop | month_no | units
   A | 1 | 8
   A | 3 | 0
   A | 12 | 6
   B | 2 | 3
   B | 12 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_yearly?
   If you use a DATA step, stop just after reading the first observation. Watch shop,
   m1, m2 as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result(KEEP=shop month_no units);
  SET work.sl_yearly;
  LENGTH month_no units 8;
  CALL MISSING(month_no, units);
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'A' AND month_no = 1 AND units = 8) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'A' AND month_no = 3 AND units = 0) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'A' AND month_no = 12 AND units = 6) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'B' AND month_no = 2 AND units = 3) */
/* @assert row_count(work.sl_result, equals=1, where=shop = 'B' AND month_no = 12 AND units = 5) */
