/* Q633   5 kyu   The solar fair rankings
   Dense ranking within groups · solar panels

   A science fair ranks the panels at each school by output. Identical rounded readings share a
   position on the scoreboard.

   Set value to the average of the available morning and evening readings. Round to the nearest
   integer, with exact halves rounded up.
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
  INPUT id crew :$2. morning evening;
  DATALINES;
1 A 6 6
2 A 4 .
3 A 0 .
4 A 0 1
5 B 7 8
6 B . 4
7 B 5 7
8 B 8 8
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
   3 | 4
   4 | 3
   5 | 1
   6 | 3
   7 | 2
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch morning=7,
   evening=8. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 1) */
