/* Q979   3 kyu   Harvest seasons · All close pairs
   All close pairs in harvest seasons

   Return the calendar quarter numbered 1 through 4 for each ISO harvest date. Call this result value. Within
   each crew form unordered pairs of different records whose values differ by at most 1. Return the
   smaller id as lo_id, larger as hi_id and absolute gap. Keep distinct records with equal values.

   Write work.sl_result with lo_id, hi_id, gap.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Kirk Paul Lafler (2017)
   Advanced Programming Techniques with PROC SQL
   PDF page 15   https://saslexicon.org/SUGI_SGF/2017/0930-2017.pdf#page=15
   A strict comparison on IDs eliminates mirrored pairs without eliminating equal measurements. Apply the
   distance constraint within each group.
   Which ordering rule stops a pair from appearing twice? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2024-01-01
2 A 2024-03-31
3 A 2024-07-01
4 A 2024-06-30
5 B 2024-09-30
6 B 2023-12-31
7 B 2025-10-01
8 B 2024-04-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | gap
   1 | 2 | 0
   1 | 4 | 1
   2 | 4 | 1
   3 | 4 | 1
   5 | 6 | 1
   5 | 7 | 1
   5 | 8 | 1
   6 | 7 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   harvest=2024-09-30. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (lo_id num, hi_id num, gap num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 2 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 3 AND hi_id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 6 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 7 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 8 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 7 AND gap = 0) */
