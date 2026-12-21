/* Q919   3 kyu   A shared table at the fair
   Self-joins without duplicates · badge suffixes

   The host wants to seat two parties of similar size opposite each other. Find all possible
   introductions within each hall.

   Set value to the integer represented by the last hyphen-separated part of badge. Ignore leading
   zeros in that part.
   Form every pair of different records from the same crew whose values differ by at most 4. Include
   records with equal values.
   Return each pair once, with the smaller id as lo_id, the larger as hi_id and the absolute
   difference as gap.

   Output work.sl_result   lo_id (number), hi_id (number), gap (number) */

/* Related reading   Kirk Paul Lafler (2017)
   Advanced Programming Techniques with PROC SQL
   PDF page 15   https://saslexicon.org/SUGI_SGF/2017/0930-2017.pdf#page=15
   Draw the candidate matches before applying the join condition. Decide whether two rows should
   meet by position, by key or by a comparison.
   What extra condition on a join would eliminate a mirrored pair? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. badge :$32.;
  DATALINES;
1 A N-0
2 A NE-X-08
3 A S-004
4 A E-006
5 B Z-008
6 B Q-6
7 B W-01
8 B R-A-4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | gap
   1 | 3 | 4
   2 | 3 | 4
   2 | 4 | 2
   3 | 4 | 2
   5 | 6 | 2
   5 | 8 | 4
   6 | 8 | 2
   7 | 8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch badge=Z-008.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 3 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 3 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 4 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 3 AND hi_id = 4 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 6 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 8 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 8 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 7 AND hi_id = 8 AND gap = 3) */
