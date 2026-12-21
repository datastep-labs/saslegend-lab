/* Q376   6 kyu   After a change of cartons
   Previous observations and group boundaries · loaded pallets

   The packing team switched to a new carton size. Track the gain or loss in percentage points
   between successive pallets.

   Set value to the percentage of capacity used. Capacity is positive. Round to the nearest whole
   percent, with exact halves rounded up.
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
  INPUT id crew :$2. used capacity;
  DATALINES;
1 A 4 5
2 A 2 5
3 A 0 8
4 A 4 10
5 B 8 10
6 B 6 10
7 B 1 8
8 B 3 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | -40
   3 | -40
   4 | 40
   5 | .
   6 | -20
   7 | -47
   8 | 47
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch used=8,
   capacity=10. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = -40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = -40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 40) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = -47) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = 47) */
