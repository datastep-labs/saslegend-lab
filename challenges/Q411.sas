/* Q411   6 kyu   A shift in the starting point
   Previous observations and group boundaries · laser gates

   The athletes move the blocks between trials. Track how far the first recorded break shifts along
   the lane for each training group.

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
   Read each crew in increasing id order. Return id and change, the current value minus the previous
   value in that crew.
   Leave change missing on the first row of each crew.

   Output work.sl_result   id (number), change (number) */

/* Related reading   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 4   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=4
   Draw the queue before and after each observation. Notice how skipping a function call changes
   what will be available on the following row.
   What happens to the queue if you call the look-back function only on selected rows? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A abc
2 A Xxy
3 A 1234567x
4 A abcdeFGX
5 B 123Xx
6 B abcdeX
7 B ABCDEXX
8 B abCx
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | 1
   3 | 7
   4 | 0
   5 | .
   6 | 2
   7 | 0
   8 | -2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   signal=123Xx. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, change num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -2) */
