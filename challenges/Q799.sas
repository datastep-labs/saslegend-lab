/* Q799   3 kyu   Wind tunnel · All close pairs
   All close pairs in wind tunnel

   Calculate the range of the available speeds. A single observed speed has range zero. Call this result
   value. Within each crew form unordered pairs of different records whose values differ by at most 4.
   Return the smaller id as lo_id, larger as hi_id and absolute gap. Keep distinct records with equal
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
  INPUT id crew :$2. low mid high;
  DATALINES;
1 A 3 7 6
2 A 6 . 2
3 A 11 3 9
4 A . 4 .
5 B 2 3 2
6 B 2 4 8
7 B 1 9 .
8 B . 9 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | gap
   1 | 2 | 0
   1 | 3 | 4
   1 | 4 | 4
   2 | 3 | 4
   2 | 4 | 4
   6 | 7 | 2
   6 | 8 | 0
   7 | 8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch low=2,
   mid=3, high=2. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 3 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 4 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 3 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 4 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 7 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 8 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 7 AND hi_id = 8 AND gap = 2) */
