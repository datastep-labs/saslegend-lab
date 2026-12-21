/* Q153   7 kyu   Exactly on the line
   Character length and categories · score recovery

   The scorekeeper needs to tell apart appeals that fell short, matched the benchmark or cleared it.
   A blank final card sends her back to the replay.

   Set value to the first known score in this order, final, retry, original. A zero is known. Use
   zero only as the last fallback.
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
  INPUT id crew :$2. final retry original;
  DATALINES;
1 A . . .
2 A . 6 9
3 A 4 . 7
4 A . 4 8
5 B 8 . .
6 B . . 8
7 B 0 4 5
8 B 6 1 .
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
   3 | LOW
   4 | LOW
   5 | HIGH
   6 | HIGH
   7 | LOW
   8 | AT
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch final=.,
   retry=., original=.. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND band = 'AT') */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND band = 'HIGH') */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND band = 'LOW') */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND band = 'AT') */
