/* Q303   5 kyu   The handover promise
   Character length and categories · courier overlap

   A depot promises a fixed number of training days. Sort the schedules by whether they fall short,
   meet the promise or give the drivers more time.

   Set value to the number of whole days shared by intervals a1 through a2 and b1 through b2. Both
   endpoints count. Disjoint intervals share zero days.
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
  INPUT id crew :$2. a1 a2 b1 b2;
  DATALINES;
1 A 3 6 1 7
2 A 1 9 2 9
3 A 4 11 2 9
4 A 1 6 1 8
5 B 2 4 4 6
6 B 2 10 5 8
7 B 1 3 4 8
8 B 1 8 3 9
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
   4 | HIGH
   5 | LOW
   6 | AT
   7 | LOW
   8 | HIGH
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch a1=3, a2=6,
   b1=1. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'HIGH') */
