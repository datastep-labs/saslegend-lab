/* Q138   7 kyu   Fill the sample frame
   Character length and categories · spare tiles

   The showroom has a frame with room for a set number of loose tiles. Mark jobs leaving too few,
   exactly enough or too many.

   Set value to the number of tiles left after laying as many complete rows of the given width as
   possible.
   Give each id a band of LOW below 4, AT for exactly 4 and HIGH above 4. Keep only id and band.

   Output work.sl_result   id (number), band (text) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   How can a comparison distinguish equality from values on either side of the boundary? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. tiles width;
  DATALINES;
1 A 16 10
2 A 17 9
3 A 9 8
4 A 12 4
5 B 8 9
6 B 24 5
7 B 20 7
8 B 14 10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | HIGH
   2 | HIGH
   3 | LOW
   4 | LOW
   5 | HIGH
   6 | AT
   7 | HIGH
   8 | AT
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch tiles=16,
   width=10. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, band CHAR(16));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'AT') */
