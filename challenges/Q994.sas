/* Q994   2 kyu   A joint class for two teams
   Self-joins without duplicates · courier overlap

   An instructor can teach two courier teams together if their training periods are similar in
   length. List every possible pair within each depot.

   Set value to the number of whole days shared by intervals a1 through a2 and b1 through b2. Both
   endpoints count. Disjoint intervals share zero days.
   Form every pair of different records from the same crew whose values differ by at most 6. Include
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
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 3 6 1 7
2 A 2 10 5 8
3 A 4 11 2 9
4 A 1 3 4 8
5 B 1 9 2 9
6 B 1 6 1 8
7 B 1 8 3 9
8 B 2 4 4 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   lo_id | hi_id | gap
   1 | 2 | 0
   1 | 3 | 2
   1 | 4 | 4
   2 | 3 | 2
   2 | 4 | 4
   3 | 4 | 6
   5 | 6 | 2
   5 | 7 | 2
   6 | 7 | 0
   6 | 8 | 5
   7 | 8 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch a1=1, a2=9,
   b1=2. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=11) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 2 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 3 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 1 AND hi_id = 4 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 3 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 2 AND hi_id = 4 AND gap = 4) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 3 AND hi_id = 4 AND gap = 6) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 6 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 5 AND hi_id = 7 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 7 AND gap = 0) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 6 AND hi_id = 8 AND gap = 5) */
/* @assert row_count(work.sl_result, equals=1, where=lo_id = 7 AND hi_id = 8 AND gap = 5) */
