/* Q1072   8 kyu   A route is a pair
   DISTINCT across several columns

   A ferry company is printing a route map. A dozen trips in one direction still earn a single
   arrow, and the return journey needs its own.

   Use PROC SQL on work.sl_sail to find each different directed route. Ignore trip and retain the
   original start and finish codes.
   Return origin and dest once per pair. A return journey is a different route.

   Output work.sl_result   origin (text), dest (text) */

/* Read first   Kirk Paul Lafler (2016)
   Advanced Programming Techniques with PROC SQL
   PDF page 2   https://saslexicon.org/WUSS/2016/2016-40_Final_Paper_PDF.pdf#page=2
   Check how DISTINCT acts on the selected columns. Try predicting what happens if one more field is
   added to the selection.
   What changes if the trip identifier is part of the selected columns? */

/* Prepared inputs */
DATA work.sl_sail;
  INPUT trip origin :$1. dest :$1.;
  DATALINES;
1 A B
2 B A
3 A C
4 A B
5 A C
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   origin | dest
   A | B
   B | A
   A | C
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many routes leave A?
   Run the program and open WORK.SL_RESULT in Libraries. A to B and B to A must survive
   as two different pairs.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (origin CHAR(1), dest CHAR(1));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=origin = 'A' AND dest = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=origin = 'B' AND dest = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=origin = 'A' AND dest = 'C') */
