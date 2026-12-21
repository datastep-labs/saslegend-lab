/* Q548   5 kyu   A board for the sponsors
   Dense ranking within groups · ticket booth

   A patron wants a list of the highest-paying bookings at each counter. Matching payments should
   receive equal billing on the display.

   Calculate value as the charge for all seats in a purchase. Apply one voucher to the whole
   purchase and never charge less than zero.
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
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 1 9 3
2 A 2 3 2
3 A 2 4 2
4 A 3 3 1
5 B 2 5 1
6 B 4 2 4
7 B 2 4 0
8 B 1 5 7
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
   3 | 2
   4 | 1
   5 | 1
   6 | 3
   7 | 2
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch seats=2,
   price=5, voucher=1. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 4) */
