/* Q188   6 kyu   Echo chamber · Three bands
   Three bands in echo chamber

   Find the last occurrence of R ignoring case, counting positions from the left. Return zero if absent. Call
   this result value. Classify each value as LOW below 4, AT for exactly 4, or HIGH above 4. Return id and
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
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A rabcdr
2 A abc
3 A abcR
4 A ABCDErr
5 B Rxy
6 B abcdeFGR
7 B 123Rz
8 B 1234567R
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
   4 | HIGH
   5 | LOW
   6 | HIGH
   7 | AT
   8 | HIGH
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   signal=rabcdr. Step through the calculation and compare with the expected output. For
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'HIGH') */
