/* Q203   7 kyu   Route depth · Three bands
   Three bands in route depth

   Count nonempty path components separated by slashes. Ignore leading, trailing and repeated slashes. Call
   this result value. Classify each value as LOW below 1, AT for exactly 1, or HIGH above 1. Return id and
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
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A x/y//z
2 A /a/
3 A m/n/o/p
4 A /x/y
5 B /a/b/c/d
6 B a/b/c
7 B d//q/
8 B ///
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | HIGH
   2 | AT
   3 | HIGH
   4 | HIGH
   5 | HIGH
   6 | HIGH
   7 | HIGH
   8 | LOW
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   route=x/y//z. Step through the calculation and compare with the expected output. For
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'LOW') */
