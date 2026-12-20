/* Q244   6 kyu   Hidden vowels · Above the floor
   Above the floor in hidden vowels

   Count occurrences of A, E, I, O and U ignoring case. Y is excluded. Call this result value. For each
   record emit one row per complete block of 1 units in value. Number blocks from 1 within each id. Omit
   records with no complete block.

   Write work.sl_result with id, block.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 5   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=5
   An explicit OUTPUT inside a loop can yield zero, one or several records from a single input.
   How many complete blocks fit when there is a remainder? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. word :$32.;
  DATALINES;
1 A teal
2 A sky
3 A area
4 A AeI
5 B moon
6 B aeio
7 B audio
8 B mythic
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | block
   1 | 1
   1 | 2
   3 | 1
   3 | 2
   3 | 3
   4 | 1
   4 | 2
   4 | 3
   5 | 1
   5 | 2
   6 | 1
   6 | 2
   6 | 3
   6 | 4
   7 | 1
   7 | 2
   7 | 3
   7 | 4
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch word=teal.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, block num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=19) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND block = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND block = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND block = 1) */
