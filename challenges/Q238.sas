/* Q238   7 kyu   Padded codes · Three bands
   Three bands in padded codes

   Count significant digits after removing leading zeroes. An all-zero code has no significant digits. Call
   this result value. Classify each value as LOW below 6, AT for exactly 6, or HIGH above 6. Return id and
   band.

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
  INPUT id crew :$2. code :$32.;
  DATALINES;
1 A 000
2 A 12345678
3 A 01234
4 A 8000
5 B 00123456
6 B 05
7 B 0123456
8 B 00087654321
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | LOW
   2 | HIGH
   3 | LOW
   4 | LOW
   5 | AT
   6 | LOW
   7 | AT
   8 | HIGH
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch code=000.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'HIGH') */
