/* Q81   8 kyu   Safe to dispatch
   Row calculation · freight desk

   A crate arrived with a bent corner. Before the courier signs for it, the shop needs a count of
   the parcels that survived.

   For each shipment, calculate value as the number of intact parcels. Subtract damaged parcels from
   the total parcels.
   Keep each id and its value, one row per input record.

   Output work.sl_result   id (number), value (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=7
   Watch the same variable at the top and bottom of successive DATA step iterations. Which
   statements make its previous value survive?
   When does SAS clear a newly calculated value as it moves from one observation to the next? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. parcels damaged;
  DATALINES;
1 A 10 2
2 A 3 3
3 A 3 2
4 A 8 4
5 B 7 1
6 B 8 2
7 B 8 0
8 B 5 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | value
   1 | 8
   2 | 0
   3 | 1
   4 | 4
   5 | 6
   6 | 6
   7 | 8
   8 | 4
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 1 in your program?
   If you use a DATA step, pause after SET with the condition id = 1. Watch parcels=10,
   damaged=2. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND value = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND value = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND value = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND value = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND value = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND value = 4) */
