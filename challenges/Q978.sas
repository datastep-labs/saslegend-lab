/* Q978   4 kyu   Harvest seasons · Paired rounds
   Paired rounds in harvest seasons

   Return the calendar quarter numbered 1 through 4 for each ISO harvest date. Call this result value. Pair
   the first record of A with the first of B, then the second with the second, and so on. Return round_no
   from 1, the absolute gap and leader as A, B or TIE. Use increasing id order within each crew. IDs 1 to
   4 belong to A and 5 to 8 to B.

   Write work.sl_result with round_no, gap, leader.
   Choose Test or Attempt in SASLegend. */

/* Related reading   Kirk Paul Lafler (2017)
   Advanced Programming Techniques with PROC SQL
   PDF page 15   https://saslexicon.org/SUGI_SGF/2017/0930-2017.pdf#page=15
   Record positions are the link. Comparing every A with every B creates extra pairs. Here consecutive IDs
   give a fixed offset.
   What is the partner of the second A record? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. harvest :$32.;
  DATALINES;
1 A 2024-09-30
2 A 2023-12-31
3 A 2024-06-30
4 A 2025-10-01
5 B 2024-01-01
6 B 2024-04-01
7 B 2024-07-01
8 B 2024-03-31
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   round_no | gap | leader
   1 | 2 | A
   2 | 2 | A
   3 | 1 | B
   4 | 3 | A
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   harvest=2024-01-01. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (round_no num, gap num, leader CHAR(16));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=4) */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 1 AND gap = 2 AND leader = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 2 AND gap = 2 AND leader = 'A') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 3 AND gap = 1 AND leader = 'B') */
/* @assert row_count(work.sl_result, equals=1, where=round_no = 4 AND gap = 3 AND leader = 'A') */
