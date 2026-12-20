/* Q108   7 kyu   Wind tunnel · Three bands
   Three bands in wind tunnel

   Calculate the range of the available speeds. A single observed speed has range zero. Call this result
   value. Classify each value as LOW below 4, AT for exactly 4, or HIGH above 4. Return id and band.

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
  INPUT id crew :$2. low mid high;
  DATALINES;
1 A 2 3 2
2 A 3 7 6
3 A . 4 .
4 A 1 9 .
5 B 11 3 9
6 B 6 . 2
7 B 2 4 8
8 B . 9 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | LOW
   2 | AT
   3 | LOW
   4 | HIGH
   5 | HIGH
   6 | AT
   7 | HIGH
   8 | HIGH
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 3 in your program?
   If you use a DATA step, pause after SET with the condition id = 3. Watch low=.,
   mid=4, high=.. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'HIGH') */
