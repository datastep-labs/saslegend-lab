/* Q461   6 kyu   When the matinee lets out
   Previous observations and group boundaries · mixed counters

   An usher thinks the crowd grew after the interval. Read the turnstile slips in order and see how
   each group changed from the last.

   Extract every digit from label in its original order, then read the result as one integer named
   value. Every label contains a digit.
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
  INPUT id crew :$2. label :$32.;
  DATALINES;
1 A 04-K
2 A Z-08
3 A A0-6
4 A 0b08
5 B ZZ0
6 B G4J
7 B 1A
8 B R06
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | change
   1 | .
   2 | 4
   3 | -2
   4 | 2
   5 | .
   6 | 4
   7 | -3
   8 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch label=ZZ0.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND change = -2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND change = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND MISSING(change)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND change = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND change = -3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND change = 5) */
