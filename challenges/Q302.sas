/* Q302   5 kyu   Courier overlap · On the line
   On the line in courier overlap

   Find the number of whole days shared by closed intervals a1 through a2 and b1 through b2. Endpoints count.
   Call this result value. Keep only records with value at least 4. Return id and value.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
   A filter changes which rows survive. Check the exact cutoff separately from the rows above it.
   Should a row exactly at the cutoff survive? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 1 3 4 8
2 A 1 8 3 9
3 A 1 6 1 8
4 A 4 11 2 9
5 B 2 4 4 6
6 B 2 10 5 8
7 B 1 9 2 9
8 B 3 6 1 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   2 | 6
   3 | 6
   4 | 6
   6 | 4
   7 | 8
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch a1=1, a2=3,
   b1=4. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
