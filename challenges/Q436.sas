/* Q436   6 kyu   Slide the end marker
   Previous observations and group boundaries · filename tails

   A photo clerk moves the right margin after printing each name. How far, and in which direction,
   should it move on the next print?

   Set value to the length of the last nonempty slash-separated part of path. If there are no parts,
   use zero.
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
  INPUT id crew :$2. path :$32.;
  DATALINES;
1 A abc/planet
2 A /abcdefgh
3 A /z/
4 A aa/bb/12345678
5 B ///
6 B moon
7 B q//wind/
8 B a/sunset
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | 2
   3 | -7
   4 | 7
   5 | .
   6 | 4
   7 | 0
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch path=///.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = -7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = 2) */
