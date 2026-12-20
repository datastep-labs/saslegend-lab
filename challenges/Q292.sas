/* Q292   6 kyu   Year tracker · On the line
   On the line in year tracker

   Calculate the ordinal day of the year for each ISO date. January 1 has value 1. Call this result value.
   Keep only records with value at least 59. Return id and value.

   Write work.sl_result with id, value.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Michael A. Raithel (2005)
   The Basics of Using SAS Indexes
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/247-30.pdf#page=5
   A filter changes which rows survive. Check the exact cutoff separately from the rows above it.
   Should a row exactly at the cutoff survive? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-03-01
2 A 2024-01-01
3 A 2023-02-28
4 A 2024-03-01
5 B 2024-02-29
6 B 2023-01-04
7 B 2024-01-02
8 B 2023-01-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 60
   3 | 59
   4 | 61
   5 | 60
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   stamp=2023-03-01. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 60) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 59) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 61) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 60) */
