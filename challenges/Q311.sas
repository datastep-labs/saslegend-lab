/* Q311   6 kyu   After the fork broke
   Previous observations and group boundaries · freight desk

   The forklift was repaired between two deliveries. The supervisor wants to see where each crew’s
   usable load rose or fell.

   For each shipment, calculate value as the number of intact parcels. Subtract damaged parcels from
   the total parcels.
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
  INPUT id crew :$2. parcels damaged;
  DATALINES;
1 A 8 2
2 A 5 1
3 A 10 2
4 A 3 2
5 B 7 1
6 B 8 4
7 B 8 0
8 B 3 3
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
   3 | 4
   4 | -7
   5 | .
   6 | -2
   7 | 4
   8 | -8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch parcels=7,
   damaged=1. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = -7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -8) */
