/* Q307   6 kyu   Signal quorum · On the line
   On the line in signal quorum

   Count receivers whose reading meets or exceeds the positive limit. Ignore missing readings. Call this
   result value. Keep only records with value at least 2. Return id and value.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
   A filter changes which rows survive. Check the exact cutoff separately from the rows above it.
   Should a row exactly at the cutoff survive? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A . 1 5 5
2 A 4 . 6 5
3 A 3 3 3 3
4 A 9 9 9 7
5 B 5 6 7 6
6 B 9 8 7 7
7 B 1 1 1 3
8 B 4 . 9 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   3 | 3
   4 | 3
   5 | 2
   6 | 3
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch r1=., r2=1,
   r3=5. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 2) */
