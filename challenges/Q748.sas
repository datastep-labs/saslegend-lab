/* Q748   5 kyu   Harvest seasons · Dense ladder
   Dense ladder in harvest seasons

   Return the calendar quarter numbered 1 through 4 for each ISO harvest date. Call this result value. Within
   each crew assign descending dense ranks. The highest value takes place 1 and ties share a place without
   leaving gaps. Return id and place.

   Write work.sl_result with id, place.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Jonas V. Bilenas (2010)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2010/sa12.pdf#page=3
   A dense rank is one plus the number of distinct larger values within the group.
   What happens to the next rank after two identical values? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2024-04-01
2 A 2024-06-30
3 A 2024-07-01
4 A 2023-12-31
5 B 2024-03-31
6 B 2024-01-01
7 B 2025-10-01
8 B 2024-09-30
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 3
   2 | 3
   3 | 2
   4 | 1
   5 | 3
   6 | 3
   7 | 1
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   harvest=2024-03-31. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 2) */
