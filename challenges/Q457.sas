/* Q457   6 kyu   Lunches claimed at the gate
   Running totals by group · badge suffixes

   A caterer totals the vouchers coming through each gate. Update each gate’s tally after every
   guest, including a guest asking for none.

   Set value to the integer represented by the last hyphen-separated part of badge. Ignore leading
   zeros in that part.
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
  INPUT id crew :$2. badge :$32.;
  DATALINES;
1 A W-01
2 A Z-008
3 A NE-X-08
4 A R-A-4
5 B E-006
6 B Q-6
7 B S-004
8 B N-0
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | balance
   1 | 1
   2 | 9
   3 | 17
   4 | 21
   5 | 6
   6 | 12
   7 | 16
   8 | 16
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch badge=E-006.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 9) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 17) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 21) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 16) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 16) */
