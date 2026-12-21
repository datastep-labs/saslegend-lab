/* Q869   2 kyu   Comparable bills for an appeal
   Self-joins without duplicates · crate tariffs

   The freight office needs examples of shipments with nearly identical bills. List all appropriate
   pairs without repeating either direction.

   Set value to the total shipping charge. Each of the first five kilograms costs one credit. Each
   kilogram above five costs three credits.
   Form every pair of different records from the same crew whose values differ by at most 14.
   Include records with equal values.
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
  INPUT id crew :$2. kg;
  DATALINES;
1 A 4
2 A 1
3 A 7
4 A 0
5 B 8
6 B 6
7 B 9
8 B 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | gap
   1 | 2 | 3
   1 | 3 | 7
   1 | 4 | 4
   2 | 3 | 10
   2 | 4 | 1
   3 | 4 | 11
   5 | 6 | 6
   5 | 7 | 3
   5 | 8 | 9
   6 | 7 | 9
   6 | 8 | 3
   7 | 8 | 12
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch kg=8. Step
   through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=12) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 2 AND gap = 3) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 3 AND gap = 7) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 4 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 3 AND gap = 10) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 3 AND hi_id = 4 AND gap = 11) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 6 AND gap = 6) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 7 AND gap = 3) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 8 AND gap = 9) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 7 AND gap = 9) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 8 AND gap = 3) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 7 AND hi_id = 8 AND gap = 12) */
