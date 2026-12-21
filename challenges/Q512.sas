/* Q512   6 kyu   A week of market rewards
   Running totals by group · market weeks

   A stall gives a customer one stamp on Sunday, two on Monday and so on. Keep a running count of
   the stamps each stall hands out.

   Read the ISO date stamp. Set value to the weekday number, with Sunday equal to 1 and Saturday
   equal to 7.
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
1 A 2024-01-05
2 A 2024-01-04
3 A 2024-01-07
4 A 2024-01-01
5 B 2024-01-03
6 B 2024-01-06
7 B 2024-01-13
8 B 2024-01-02
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 6
   2 | 11
   3 | 12
   4 | 14
   5 | 4
   6 | 11
   7 | 18
   8 | 21
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   stamp=2024-01-03. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 11) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 21) */
