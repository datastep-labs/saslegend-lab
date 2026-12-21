/* Q16   6 kyu   The baggage desk
   User-defined formats

   Passengers keep moving books between bags at the airport scales. Every desk needs to print the
   same fee label for the same weight.

   Define a numeric SAS format for weight in kg. Use Free below 10, Basic from 10 through 20
   inclusive, and Extra above 20.
   Store the formatted label as the character variable fare.

   Output work.sl_result   id (number), fare (text) */

/* Read first   Arthur L. Carpenter (2016)
   Building and Using User Defined Formats
   PDF page 3   https://support.sas.com/resources/papers/proceedings16/4021-2016.pdf#page=3
   Inspect the examples of open and closed range endpoints. A boundary value should belong to
   exactly one label.
   Where should the endpoints of adjacent ranges fall? */

/* Prepared inputs */
DATA work.sl_bags;
  INPUT id kg;
  DATALINES;
1 0
2 9.5
3 10
4 20
5 20.1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | fare
   1 | Free
   2 | Free
   3 | Basic
   4 | Basic
   5 | Extra
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_bags?
   If you use a DATA step, stop just after reading the first observation. Watch id, kg
   as you step to the next row. If you use a procedure, inspect its output in Libraries.
*/
/* Your program */
/* Your code here. Define the format, then create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, fare CHAR(64));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND fare = 'Free') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND fare = 'Free') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND fare = 'Basic') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND fare = 'Basic') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND fare = 'Extra') */
