/* Q88   7 kyu   Cash drawer signals
   Character length and categories · ticket booth

   A new till flashes a different signal for a payment below, at or above the cash handling limit.
   The manager wants to test all three.

   Calculate value as the charge for all seats in a purchase. Apply one voucher to the whole
   purchase and never charge less than zero.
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
  INPUT id crew :$2. seats price voucher;
  DATALINES;
1 A 1 9 3
2 A 2 5 1
3 A 4 2 4
4 A 3 3 1
5 B 1 5 7
6 B 2 4 0
7 B 2 4 2
8 B 2 3 2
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
   3 | LOW
   4 | HIGH
   5 | LOW
   6 | HIGH
   7 | AT
   8 | LOW
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch seats=1,
   price=9, voucher=3. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'LOW') */
