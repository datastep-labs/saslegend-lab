/* Q442   6 kyu   How many calls got through?
   Running totals by group · radio bursts

   Each watch keeps a count of received calls from the moment it takes over. Rebuild that tally from
   the recordings.

   Set value to the number of nonoverlapping AB pairs in pulse, ignoring case. Count only adjacent A
   and B characters in that order.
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
  INPUT id crew :$2. pulse :$32.;
  DATALINES;
1 A ABab
2 A AA
3 A aBABab
4 A zABaBab
5 B ABABABAB
6 B abAbABAb
7 B abXXab
8 B AbB
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 2
   2 | 2
   3 | 5
   4 | 8
   5 | 4
   6 | 8
   7 | 10
   8 | 11
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   pulse=ABABABAB. Step through the calculation and compare with the expected output.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 11) */
