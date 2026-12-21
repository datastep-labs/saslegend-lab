/* Q253   7 kyu   A linen pack for every stay
   Character length and categories · calendar nights

   The housekeeper packs linen for a standard stay. Which bookings leave clean sets behind and which
   will need a second visit?

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-01-31 2024-02-01
2 A 2024-04-04 2024-04-10
3 A 2024-02-26 2024-03-03
4 A 2025-02-21 2025-03-01
5 B 2024-01-30 2024-02-07
6 B 2024-02-29 2024-02-29
7 B 2024-06-11 2024-06-15
8 B 2024-12-29 2025-01-02
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | band
   1 | LOW
   2 | AT
   3 | AT
   4 | HIGH
   5 | HIGH
   6 | LOW
   7 | LOW
   8 | LOW
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch
   arrive=2024-01-31, leave=2024-02-01. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'LOW') */
