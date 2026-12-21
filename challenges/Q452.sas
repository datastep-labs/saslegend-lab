/* Q452   6 kyu   The rewind meter
   Running totals by group · first anomaly

   Each rejected card adds its stopping position to a machine’s rewind meter. Good cards go straight
   through without using the motor.

   Set value to the one-based position of the first character in tag that is neither an uppercase
   English letter nor a digit. Use zero for a valid tag.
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
  INPUT id crew :$2. tag :$32.;
  DATALINES;
1 A A12
2 A 1234567!
3 A ABCd
4 A ZZZ22_
5 B AAAAAAA-
6 B aZ
7 B ABC12-
8 B 123.
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 0
   2 | 8
   3 | 12
   4 | 18
   5 | 8
   6 | 9
   7 | 15
   8 | 19
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   tag=AAAAAAA-. Step through the calculation and compare with the expected output. For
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 18) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 19) */
