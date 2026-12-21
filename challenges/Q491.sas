/* Q491   6 kyu   Passing the club flag
   Previous observations and group boundaries · member milestones

   A flag moves from member to member in register order. How many years of experience does each
   handover add or lose for the next leg?

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2016-12-12 2024-12-12
2 A 2018-06-04 2024-06-04
3 A 2015-03-10 2024-03-09
4 A 2020-03-01 2024-03-15
5 B 2023-12-31 2024-01-01
6 B 2017-05-04 2023-05-04
7 B 2024-01-01 2025-01-01
8 B 2019-08-01 2023-08-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | -2
   3 | 2
   4 | -4
   5 | .
   6 | 6
   7 | -5
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2023-12-31, today_iso=2024-01-01. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = -4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = -5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = 3) */
