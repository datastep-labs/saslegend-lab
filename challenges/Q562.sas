/* Q562   5 kyu   Empty berths · Count once
   Count once in empty berths

   Count vacant bays. A dot denotes vacancy and zero denotes a parked vehicle. Call this result value. Report
   each crew and its number of distinct values as kinds. Also return extras, the number of rows left after
   subtracting one for each distinct value. Count zero as a value.

   Write work.sl_result with crew, kinds, extras.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 12   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=12
   Counting all rows and counting distinct values answer different questions. Their difference measures
   excess observations.
   How many extra observations does a value occurring three times contribute? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. bay1 bay2 bay3 bay4;
  DATALINES;
1 A . . . .
2 A 1 2 0 3
3 A 2 3 . .
4 A . . . .
5 B 1 2 0 .
6 B . 0 . .
7 B 0 . 2 .
8 B . . . 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | kinds | extras
   A | 3 | 1
   B | 3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bay1=1,
   bay2=2, bay3=0. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (crew CHAR(16), kinds num, extras num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND kinds = 3 AND extras = 1) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND kinds = 3 AND extras = 1) */
