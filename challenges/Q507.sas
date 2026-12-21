/* Q507   6 kyu   The engineer’s hour meter
   Running totals by group · night ferry

   A faulty meter stopped recording whole sailing hours. Restore the running reading for each boat
   from its departure and docking times.

   Set value to the number of whole hours from depart to dock. A smaller arrival time means the next
   day. Identical times mean zero elapsed hours.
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
  INPUT id crew :$2. depart :$32. dock :$32.;
  DATALINES;
1 A 22:00 04:00
2 A 23:45 07:45
3 A 09:30 14:15
4 A 00:10 04:10
5 B 17:00 23:00
6 B 23:00 00:00
7 B 01:30 01:30
8 B 05:15 13:15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 6
   2 | 14
   3 | 18
   4 | 22
   5 | 6
   6 | 7
   7 | 7
   8 | 15
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   depart=17:00, dock=23:00. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 22) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 15) */
