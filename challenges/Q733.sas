/* Q733   4 kyu   Last off the night shift
   Dense ranking within groups · watch changes

   The union reviews handovers in order of lateness. A boat arriving a minute before the next hour
   stays with the others in its hour.

   Read stamp as a SAS datetime string. Set value to its hour on a 24-hour clock, from 0 to 23.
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
1 A 05JAN2024:06:30:00
2 A 01JAN2024:06:30:00
3 A 04JAN2024:04:59:59
4 A 03JAN2024:08:00:00
5 B 07JAN2024:01:00:00
6 B 02JAN2024:00:20:00
7 B 08JAN2024:08:50:00
8 B 06JAN2024:04:00:00
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | place
   1 | 2
   2 | 2
   3 | 3
   4 | 1
   5 | 3
   6 | 4
   7 | 1
   8 | 2
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=07JAN2024:01:00:00. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND place = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND place = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND place = 2) */
