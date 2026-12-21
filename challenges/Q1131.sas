/* Q1131   7 kyu   Rates in memory
   Temporary array constants and safe lookup

   The delivery office has a three-zone rate card pinned to the wall. A new hire has been quoting
   the price of one box for an entire order.

   Use a temporary array of delivery fees. Zones 1, 2 and 3 cost 4, 7 and 9 respectively for each
   box in work.sl_ship.
   Return order_id and fee. Leave fee missing for an unknown zone, a zone outside 1 through 3, or an
   unknown box count. All known zones are integers.

   Output work.sl_result   order_id (number), fee (number) */

/* Read first   Steve First and Teresa Schudrowitz (2005)
   Arrays Made Easy: An Introduction to Arrays and Array Processing
   PDF page 5   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/242-30.pdf#page=5
   Look for the two coordinates in a sales table, then compare the way the temporary rate table
   stores constants.
   What does the position of a constant mean in a lookup table? */

/* Prepared inputs */
DATA work.sl_ship;
  INPUT order_id zone boxes;
  DATALINES;
1 3 2
2 2 0
3 4 1
4 . 7
5 1 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   order_id | fee
   1 | 18
   2 | 0
   3 | .
   4 | .
   5 | .
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which rate applies to the two boxes in order 1?
   Pause after a read. Verify that an invalid zone never reaches a subscript and a valid
   zero costs nothing.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (order_id num, fee num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 1 AND fee = 18) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 2 AND fee = 0) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 3 AND fee = .) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 4 AND fee = .) */
/* @assert row_count(work.sl_result, equals=1, where=order_id = 5 AND fee = .) */
