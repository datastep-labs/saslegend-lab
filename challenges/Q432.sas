/* Q432   6 kyu   The cost of walking the tree
   Running totals by group · route depth

   The archive bills two research groups by the number of directories visited. Reopen each route
   from the top and update the bill.

   Set value to the number of nonempty components of route. Slashes separate components. Ignore
   leading, trailing and repeated slashes.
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
  INPUT id crew :$2. route :$32.;
  DATALINES;
1 A a/b/c
2 A /a/
3 A /x/y
4 A ///
5 B d//q/
6 B x/y//z
7 B m/n/o/p
8 B /a/b/c/d
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 3
   2 | 4
   3 | 6
   4 | 6
   5 | 2
   6 | 5
   7 | 9
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch route=d//q/.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 13) */
