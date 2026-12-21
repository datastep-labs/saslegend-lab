/* Q356   6 kyu   Has demand for drivers risen?
   Previous observations and group boundaries · parcel batches

   The transport manager wants to know how many more or fewer drivers each departure needs than the
   previous one from that depot.

   Set value to the fewest trucks needed to carry boxes, given each truck’s capacity. A partial load
   needs a truck. An empty shipment needs none.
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
  INPUT id crew :$2. boxes capacity;
  DATALINES;
1 A 31 4
2 A 7 2
3 A 24 3
4 A 20 5
5 B 1 6
6 B 16 3
7 B 12 2
8 B 0 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | -4
   3 | 4
   4 | -4
   5 | .
   6 | 5
   7 | 0
   8 | -6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch boxes=1,
   capacity=6. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = -4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = -4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -6) */
