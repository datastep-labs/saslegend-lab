/* Q211   7 kyu   Radio bursts · Raw readings
   Raw readings in radio bursts

   Count non-overlapping occurrences of AB ignoring case. Other letters are noise. Return id and the result
   as value for every record.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Mike Zdeb (2009)
   Searching for Variable Values with CAT Functions: An Alternative to Arrays and Loops
   PDF page 5   https://saslexicon.org/NESUG/2009/FF04.pdf#page=5
   Compute the value at the original row level before changing the shape of the table.
   Which input is most likely to expose a boundary error? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A ABABABAB
2 A abXXab
3 A AbB
4 A zABaBab
5 B ABab
6 B abAbABAb
7 B aBABab
8 B AA
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 4
   2 | 2
   3 | 1
   4 | 3
   5 | 2
   6 | 4
   7 | 3
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   pulse=ABABABAB. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
