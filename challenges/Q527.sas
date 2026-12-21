/* Q527   6 kyu   Berth days for hire
   Running totals by group · port windows

   The port sells time on several berths, sometimes on the same dates. Keep a running total of berth
   days offered by each harbour office.

   Set value to the number of operating days from lo through hi, including both endpoints. A
   reversed interval covers zero days.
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
  INPUT id crew :$2. lo hi;
  DATALINES;
1 A 1 8
2 A 7 10
3 A 3 8
4 A 6 9
5 B 6 6
6 B 8 2
7 B 2 9
8 B 1 6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 8
   2 | 12
   3 | 18
   4 | 22
   5 | 1
   6 | 1
   7 | 9
   8 | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch lo=6, hi=6.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 22) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 15) */
