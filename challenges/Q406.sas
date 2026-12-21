/* Q406   6 kyu   A jump in the freight bill
   Previous observations and group boundaries · crate tariffs

   The exporter wants to see how much each successive crate changed the quoted price. The answer
   depends on the tariff, not just weight.

   Set value to the total shipping charge. Each of the first five kilograms costs one credit. Each
   kilogram above five costs three credits.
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
  INPUT id crew :$2. kg;
  DATALINES;
1 A 1
2 A 4
3 A 0
4 A 9
5 B 7
6 B 6
7 B 8
8 B 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | 3
   3 | -4
   4 | 17
   5 | .
   6 | -3
   7 | 6
   8 | -9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch kg=7. Step
   through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = -4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = -3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = -9) */
