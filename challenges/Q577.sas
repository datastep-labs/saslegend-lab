/* Q577   4 kyu   Backup bids · Count once
   Count once in backup bids

   Find the second largest bid. Equal bids take separate positions. Ignore missing bids. Call this result
   value. Report each crew and its number of distinct values as kinds. Also return extras, the number of
   rows left after subtracting one for each distinct value. Count zero as a value.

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
  INPUT id crew :$2. bid1 bid2 bid3 bid4;
  DATALINES;
1 A 0 1 9 0
2 A 4 5 3 2
3 A 8 9 7 5
4 A 1 . 0 0
5 B 9 6 4 .
6 B 4 1 5 2
7 B 9 . . 6
8 B 8 8 3 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   crew | kinds | extras
   A | 4 | 0
   B | 3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bid1=9,
   bid2=6, bid3=4. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=crew = 'A' AND kinds = 4 AND extras = 0) */
/* @assert row_count(work.sl_result, equals=1, where=crew = 'B' AND kinds = 3 AND extras = 1) */
