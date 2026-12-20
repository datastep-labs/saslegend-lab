/* Q242   7 kyu   Hidden vowels · On the line
   On the line in hidden vowels

   Count occurrences of A, E, I, O and U ignoring case. Y is excluded. Call this result value. Keep only
   records with value at least 2. Return id and value.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
   A filter changes which rows survive. Check the exact cutoff separately from the rows above it.
   Should a row exactly at the cutoff survive? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. word :$32.;
  DATALINES;
1 A AeI
2 A mythic
3 A sky
4 A audio
5 B area
6 B teal
7 B moon
8 B aeio
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 3
   4 | 4
   5 | 3
   6 | 2
   7 | 2
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch word=AeI.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
