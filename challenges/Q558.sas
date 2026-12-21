/* Q558   5 kyu   Who hears the most?
   Dense ranking within groups · radio towers

   The broadcast center lists towers by how many receivers answer. Several masts can share the same
   position in the directory.

   Set value to the number of receivers reporting a measurement. A numeric zero counts as a report
   and a dot means no report.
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
  INPUT id crew :$2. north east south west;
  DATALINES;
1 A . 1 0 1
2 A 0 . 2 .
3 A 1 1 1 1
4 A 1 . 2 3
5 B 1 . . .
6 B 2 3 4 5
7 B . . . .
8 B 1 3 . .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 2
   2 | 3
   3 | 1
   4 | 2
   5 | 3
   6 | 1
   7 | 4
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch north=1,
   east=., south=.. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 2) */
