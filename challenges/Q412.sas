/* Q412   6 kyu   A relay of beam scores
   Running totals by group · laser gates

   Each team earns points equal to the position of its first broken beam. The scoreboard needs a
   running total as runners finish.

   Find the first X in signal, ignoring case. Store its one-based position as value, or zero when
   absent.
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
  INPUT id crew :$2. signal :$32.;
  DATALINES;
1 A abcdeFGX
2 A Xxy
3 A 123Xx
4 A 1234567x
5 B abcdeX
6 B abCx
7 B abc
8 B ABCDEXX
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 8
   2 | 9
   3 | 13
   4 | 21
   5 | 6
   6 | 10
   7 | 10
   8 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   signal=abcdeX. Step through the calculation and compare with the expected output. For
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 21) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 16) */
