/* Q47   4 kyu   Two keys to the depot
   Composite hash keys

   Attach the correct fee for each route and tier. Keep unknown combinations with a missing fee. Each route-tier pair is unique.

   Use work.sl_rates and work.sl_boxes. Create the following output.
   work.sl_result   id, fee
   Choose Test or Attempt in SASLegend. */

/* Read first   Arthur L. Carpenter (2018)
   Using Memory Resident Hash Tables to Manage Your Lookup Control Files
   PDF page 3   https://saslexicon.org/SUGI_SGF/2018/2399-2018.pdf#page=3
   What makes a lookup key unique in this example? */

/* Prepared inputs */
DATA work.sl_rates;
  INPUT route :$5. tier :$5. fee;
  DATALINES;
Red Eco 3
Red Air 8
Blue Eco 4
;
RUN;

DATA work.sl_boxes;
  INPUT id route :$5. tier :$5.;
  DATALINES;
1 Red Air
2 Blue Air
3 Red Eco
4 Blue Eco
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | fee
   1 | 8
   2 | .
   3 | 3
   4 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_rates?
   If you use a DATA step, stop just after reading the first observation. Watch route,
   tier, fee as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, fee num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND fee = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND MISSING(fee)) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND fee = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND fee = 4) */
