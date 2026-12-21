/* Q382   6 kyu   The real running score
   Running totals by group · score recovery

   A replay has overturned several results on the match board. Bring each team’s running total up to
   date from the official records.

   Set value to the first known score in this order, final, retry, original. A zero is known. Use
   zero only as the last fallback.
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
  INPUT id crew :$2. final retry original;
  DATALINES;
1 A . 6 9
2 A . . 8
3 A 0 4 5
4 A 6 1 .
5 B 8 . .
6 B . . .
7 B 4 . 7
8 B . 4 8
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
   3 | 14
   4 | 20
   5 | 8
   6 | 8
   7 | 12
   8 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch final=8,
   retry=., original=.. Step through the calculation and compare with the expected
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 16) */
