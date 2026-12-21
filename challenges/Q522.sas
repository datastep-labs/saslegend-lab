/* Q522   6 kyu   A page for every day
   Running totals by group · year tracker

   A diary workshop prints a page for every day from New Year through each customer’s chosen date.
   Reconstruct the total print run at each press.

   Set value to the one-based day number of the year for the ISO date stamp. January 1 is day 1.
   Include leap days.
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
  INPUT id crew :$2. stamp :$32.;
  DATALINES;
1 A 2023-01-01
2 A 2024-01-01
3 A 2024-01-02
4 A 2024-03-01
5 B 2023-02-28
6 B 2024-02-29
7 B 2023-01-04
8 B 2023-03-01
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 2
   3 | 4
   4 | 65
   5 | 59
   6 | 119
   7 | 123
   8 | 183
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2023-02-28. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 65) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 59) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 119) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 123) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 183) */
