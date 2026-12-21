/* Q312   6 kyu   Space on the barge
   Running totals by group · freight desk

   Each crew loads a separate hold on the river barge. The skipper wants the running count as the
   pallets come aboard.

   For each shipment, calculate value as the number of intact parcels. Subtract damaged parcels from
   the total parcels.
   In increasing id order within each crew, add each value to a running balance. Start at zero for
   each new crew. Return id and balance after every addition.

   Output work.sl_result   id (number), balance (number) */

/* Related reading   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 7   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=7
   Watch the same variable at the top and bottom of successive DATA step iterations. Which
   statements make its previous value survive?
   When does a sum statement retain its previous value, and when should you reset it? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. parcels damaged;
  DATALINES;
1 A 8 4
2 A 8 0
3 A 10 2
4 A 5 1
5 B 3 3
6 B 7 1
7 B 3 2
8 B 8 2
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 4
   2 | 12
   3 | 20
   4 | 24
   5 | 0
   6 | 6
   7 | 7
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch parcels=3,
   damaged=3. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, balance num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 24) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 13) */
