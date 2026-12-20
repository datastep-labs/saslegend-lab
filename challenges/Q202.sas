/* Q202   7 kyu   Route depth · On the line
   On the line in route depth

   Count nonempty path components separated by slashes. Ignore leading, trailing and repeated slashes. Call
   this result value. Keep only records with value at least 1. Return id and value.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
   A filter changes which rows survive. Check the exact cutoff separately from the rows above it.
   Should a row exactly at the cutoff survive? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A /a/b/c/d
2 A a/b/c
3 A /x/y
4 A ///
5 B d//q/
6 B x/y//z
7 B /a/
8 B m/n/o/p
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 3
   3 | 2
   5 | 2
   6 | 3
   7 | 1
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   route=/a/b/c/d. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
