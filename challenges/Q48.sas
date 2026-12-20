/* Q48   4 kyu   One lap per crew
   DOW loop

   The data are sorted by crew. Read a complete crew per outer DATA step iteration. Return laps and total elapsed seconds.

   Use work.sl_laps. Create the following output.
   work.sl_result   crew, laps, elapsed
   Choose Test or Attempt in SASLegend. */

/* Read first   Paul M. Dorfman and Lessia S. Shajenko (2012)
   HOW to DOW
   PDF page 2   https://support.sas.com/resources/papers/proceedings12/156-2012.pdf#page=2
   Where does one group end and the next begin? */

/* Prepared inputs */
DATA work.sl_laps;
  INPUT crew :$5. seconds;
  DATALINES;
A 6
A 4
B 8
C 2
C 3
C 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | laps | elapsed
   A | 2 | 10
   B | 1 | 8
   C | 3 | 10
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_laps?
   If you use a DATA step, stop just after reading the first observation. Watch crew,
   seconds as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
DATA work.sl_result;
  SET work.sl_laps;
  LENGTH elapsed laps 8;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND laps = 2 AND elapsed = 10) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND laps = 1 AND elapsed = 8) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'C' AND laps = 3 AND elapsed = 10) */
