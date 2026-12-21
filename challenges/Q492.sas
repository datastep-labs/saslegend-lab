/* Q492   6 kyu   Years on the water
   Running totals by group · member milestones

   A skipper totals the completed years of club service aboard each boat. Rebuild her count as
   members step on board.

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2024-01-01 2025-01-01
2 A 2023-12-31 2024-01-01
3 A 2015-03-10 2024-03-09
4 A 2016-12-12 2024-12-12
5 B 2020-03-01 2024-03-15
6 B 2017-05-04 2023-05-04
7 B 2019-08-01 2023-08-01
8 B 2018-06-04 2024-06-04
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 1
   3 | 9
   4 | 17
   5 | 4
   6 | 10
   7 | 14
   8 | 20
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2020-03-01, today_iso=2024-03-15. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 20) */
