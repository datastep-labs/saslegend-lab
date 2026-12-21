/* Q206   7 kyu   The tiny camera screen
   Row calculation · filename tails

   A photographer sees just the last part of each path on a camera screen. Measure what must fit,
   including names made entirely of digits.

   Set value to the length of the last nonempty slash-separated part of path. If there are no parts,
   use zero.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ron Cody (2007)
   An Introduction to SAS Character Functions
   PDF page 8   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/217-2007.pdf#page=8
   Read the word numbers from both ends of a string. Decide exactly which characters can separate
   two parts.
   Which end of the string does a negative word number count from? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. path :$32.;
  DATALINES;
1 A q//wind/
2 A aa/bb/12345678
3 A a/sunset
4 A /abcdefgh
5 B ///
6 B moon
7 B abc/planet
8 B /z/
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 8
   3 | 6
   4 | 8
   5 | 0
   6 | 4
   7 | 6
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   path=q//wind/. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 1) */
