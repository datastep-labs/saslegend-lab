/* Q193   7 kyu   Printed serials · Three bands
   Three bands in printed serials

   Count only decimal digits in each serial. Include leading zeroes in the count. Call this result value.
   Classify each value as LOW below 4, AT for exactly 4, or HIGH above 4. Return id and band.

   Write work.sl_result with id, band.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Ron Cody (2018)
   A Survey of Some of the Most Useful SAS Functions
   PDF page 2   https://support.sas.com/resources/papers/proceedings18/1688-2018.pdf#page=2
   Partition the range so the three conditions are mutually exclusive. Allocate enough space for the longest
   label.
   Which branch handles the exact boundary? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. serial :$32.;
  DATALINES;
1 A 00000000
2 A z9
3 A 0000
4 A ZX
5 B ABC001234Z
6 B A1234B
7 B A000123
8 B 1234-5678
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | HIGH
   2 | LOW
   3 | AT
   4 | LOW
   5 | HIGH
   6 | AT
   7 | HIGH
   8 | HIGH
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   serial=00000000. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, band CHAR(16));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'HIGH') */
