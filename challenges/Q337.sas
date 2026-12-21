/* Q337   6 kyu   How much turbulence so far?
   Running totals by group · wind tunnel

   The lab uses cumulative speed swing as a simple test workload measure. Each crew has its own
   meter to reset.

   Calculate value as the difference between the highest and lowest known speeds in the row. A lone
   speed has a range of zero.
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
  INPUT id crew :$2. low mid high;
  DATALINES;
1 A . 4 .
2 A 2 4 8
3 A 6 . 2
4 A 11 3 9
5 B . 9 3
6 B 3 7 6
7 B 2 3 2
8 B 1 9 .
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 0
   2 | 6
   3 | 10
   4 | 18
   5 | 6
   6 | 10
   7 | 11
   8 | 19
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch low=.,
   mid=9, high=3. Step through the calculation and compare with the expected output. For
   a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 19) */
