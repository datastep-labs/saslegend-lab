/* Q186   6 kyu   The last sound in the hall
   Row calculation · echo chamber

   A sound engineer marked each reflected pulse with an R. The logger switched to lowercase halfway
   through. When did the last echo arrive?

   Find the last R in signal, ignoring case. Store its position counted from the left as value. Use
   zero when absent.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Peter Eberhardt and Lucheng Shao (2014)
   Functioning at a Higher Level: Using SAS Functions to Improve Your Code
   PDF page 11   https://pharmasug.org/proceedings/2014/TT/PharmaSUG-2014-TT06.pdf#page=11
   Compare searches from different starting positions. Track the direction of the search and the
   direction used to report the position.
   Which way does the search move when the starting position is negative? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A abcdeFGR
2 A 123Rz
3 A 1234567R
4 A Rxy
5 B abc
6 B abcR
7 B ABCDErr
8 B rabcdr
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 8
   2 | 4
   3 | 8
   4 | 1
   5 | 0
   6 | 4
   7 | 7
   8 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   signal=abcdeFGR. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 6) */
