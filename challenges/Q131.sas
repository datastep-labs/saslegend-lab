/* Q131   7 kyu   What can go in the van?
   Row calculation · bakery trays

   Ada ships only full pastry trays. An apprentice counted a half-filled tray as a whole delivery
   and the café came up short.

   Set value to the number of full trays that pieces can fill at the specified tray size. Ignore a
   final partial tray.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Arthur L. Carpenter (2012)
   Innovative Techniques: Doing More with Loops and Arrays
   PDF page 9   https://www.wuss.org/proceedings/2012/wuss2012.114.tt.pdf#page=9
   Look at how a fractional requirement becomes a whole observation count. Decide whether the
   partial unit must be kept or discarded here.
   The paper rounds up to choose a whole count. What changes if a partial group cannot count? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. pieces tray;
  DATALINES;
1 A 12 2
2 A 20 5
3 A 19 3
4 A 2 3
5 B 9 2
6 B 7 6
7 B 24 3
8 B 33 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 6
   2 | 4
   3 | 6
   4 | 0
   5 | 4
   6 | 1
   7 | 8
   8 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch pieces=12,
   tray=2. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 8) */
