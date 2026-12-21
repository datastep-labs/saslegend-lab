/* Q728   4 kyu   The longest pass for the money
   Dense ranking within groups · days left

   The travel desk advertises dates that give buyers the most days after purchase. Rank the offers,
   keeping equivalent passes together.

   Set value to the number of days still to come in the month of the ISO date stamp. Exclude stamp
   itself.
   Rank the values separately within each crew. Highest gets place 1. Equal values share a place,
   and the next distinct value takes the next integer.
   Return id and place for every record.

   Output work.sl_result   id (number), place (number) */

/* Related reading   Jonas V. Bilenas (2010)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2010/sa12.pdf#page=3
   Write out the positions immediately after a tie. The choice of tie policy determines whether the
   following position skips a number.
   What happens to the next rank after two equal results? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2025-02-20
2 A 2024-06-26
3 A 2024-02-25
4 A 2023-02-28
5 B 2024-04-29
6 B 2023-12-23
7 B 2024-01-25
8 B 2024-02-23
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 1
   2 | 2
   3 | 2
   4 | 3
   5 | 3
   6 | 1
   7 | 2
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-04-29. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 2) */
