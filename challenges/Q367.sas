/* Q367   6 kyu   A growing stock of spares
   Running totals by group · spare tiles

   Each workshop keeps its own box for leftover tiles. Show how many pieces it would hold after
   every completed job.

   Set value to the number of tiles left after laying as many complete rows of the given width as
   possible.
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
  INPUT id crew :$2. tiles width;
  DATALINES;
1 A 16 10
2 A 8 9
3 A 20 7
4 A 14 10
5 B 12 4
6 B 24 5
7 B 17 9
8 B 9 8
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
   3 | 20
   4 | 24
   5 | 0
   6 | 4
   7 | 12
   8 | 13
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch tiles=12,
   width=4. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 20) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 24) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 12) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 13) */
