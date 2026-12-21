/* Q482   6 kyu   The tour operator’s account
   Running totals by group · calendar nights

   A tour operator pays by the night and keeps a separate tab at each inn. The owner wants every
   subtotal checked before sending the invoice.

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-02-29 2024-02-29
2 A 2024-02-26 2024-03-03
3 A 2024-12-29 2025-01-02
4 A 2024-04-04 2024-04-10
5 B 2024-01-31 2024-02-01
6 B 2024-01-30 2024-02-07
7 B 2024-06-11 2024-06-15
8 B 2025-02-21 2025-03-01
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
   4 | 16
   5 | 1
   6 | 9
   7 | 13
   8 | 21
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2024-01-31, leave=2024-02-01. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 13) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 21) */
