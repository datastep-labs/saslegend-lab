/* Q181   7 kyu   The first beam to break
   Row calculation · laser gates

   A runner crossed a training lane lined with beams. The timing crew needs the position of the
   first break, even if the logger changed case.

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Peter Eberhardt and Lucheng Shao (2014)
   Functioning at a Higher Level: Using SAS Functions to Improve Your Code
   PDF page 11   https://pharmasug.org/proceedings/2014/TT/PharmaSUG-2014-TT06.pdf#page=11
   Compare searches from different starting positions. Track the direction of the search and the
   direction used to report the position.
   How does ignoring case affect the position of the earliest match? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A 123Xx
2 A ABCDEXX
3 A abcdeFGX
4 A 1234567x
5 B abCx
6 B Xxy
7 B abc
8 B abcdeX
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 6
   3 | 8
   4 | 8
   5 | 4
   6 | 1
   7 | 0
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   signal=123Xx. Step through the calculation and compare with the expected output. For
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
