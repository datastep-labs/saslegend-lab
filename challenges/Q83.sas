/* Q83   7 kyu   Which loading bay?
   Character length and categories · freight desk

   Three bays handle light, standard and heavy loads. The painted arrows on the floor say nothing
   about damaged parcels.

   For each shipment, calculate value as the number of intact parcels. Subtract damaged parcels from
   the total parcels.
   Give each id a band of LOW below 6, AT for exactly 6 and HIGH above 6. Keep only id and band.

   Output work.sl_result   id (number), band (text) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 11   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=11
   Follow the expression that evaluates a condition. The result can be stored, counted or used to
   decide whether to write the row.
   How can a comparison distinguish equality from values on either side of the boundary? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. parcels damaged;
  DATALINES;
1 A 8 2
2 A 10 2
3 A 8 0
4 A 3 2
5 B 7 1
6 B 8 4
7 B 5 1
8 B 3 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | AT
   2 | HIGH
   3 | HIGH
   4 | LOW
   5 | AT
   6 | LOW
   7 | LOW
   8 | LOW
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch parcels=8,
   damaged=2. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'LOW') */
