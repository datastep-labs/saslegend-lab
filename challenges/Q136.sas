/* Q136   7 kyu   The mosaic box
   Row calculation · spare tiles

   A tiler keeps the leftovers after laying complete rows. The school wants to know what will be
   available for its mosaic.

   Set value to the number of tiles left after laying as many complete rows of the given width as
   possible.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 8   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=8
   Track a rotating index as it reaches the last position and begins again. The same arithmetic
   describes complete cycles and remainders.
   Look at how a repeating array index wraps around. How many tiles would be left after the last
   complete cycle? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. tiles width;
  DATALINES;
1 A 8 9
2 A 14 10
3 A 16 10
4 A 17 9
5 B 20 7
6 B 24 5
7 B 9 8
8 B 12 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 8
   2 | 4
   3 | 6
   4 | 8
   5 | 6
   6 | 4
   7 | 1
   8 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch tiles=8,
   width=9. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, value num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 0) */
