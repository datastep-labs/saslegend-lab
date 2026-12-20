/* Q779   3 kyu   Ticket booth · All close pairs
   All close pairs in ticket booth

   Calculate the price of all seats after one voucher per purchase. Never charge less than zero. Call this
   result value. Within each crew form unordered pairs of different records whose values differ by at most
   8. Return the smaller id as lo_id, larger as hi_id and absolute gap. Keep distinct records with equal
   values.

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
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 1 5 7
2 A 1 9 3
3 A 4 2 4
4 A 2 4 2
5 B 3 3 1
6 B 2 5 1
7 B 2 3 2
8 B 2 4 0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | gap
   1 | 2 | 6
   1 | 3 | 4
   1 | 4 | 6
   2 | 3 | 2
   2 | 4 | 0
   3 | 4 | 2
   5 | 6 | 1
   5 | 7 | 4
   5 | 8 | 0
   6 | 7 | 5
   6 | 8 | 1
   7 | 8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=3,
   price=3, voucher=1. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=12) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 2 AND gap = 6) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 3 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 4 AND gap = 6) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 3 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 4 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 3 AND hi_id = 4 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 6 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 7 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 8 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 7 AND gap = 5) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 8 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 7 AND hi_id = 8 AND gap = 4) */
