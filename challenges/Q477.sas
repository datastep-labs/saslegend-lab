/* Q477   6 kyu   A spool for each stall
   Running totals by group · token stacks

   Two stalls draw from separate spools of paper. Reconstruct how many printed positions each has
   used as orders go through.

   Repeat token the number of times specified by copies. Use no separators. Set value to the total
   character count. Zero copies give zero characters.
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
  INPUT id crew :$2. token :$32. copies;
  DATALINES;
1 A z 0
2 A abc 2
3 A OK 2
4 A flux 1
5 B AB 4
6 B xy 3
7 B w 1
8 B ABCD 2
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
   4 | 14
   5 | 8
   6 | 14
   7 | 15
   8 | 23
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch token=AB,
   copies=4. Step through the calculation and compare with the expected output. For a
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND balance = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND balance = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND balance = 10) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND balance = 8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND balance = 14) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND balance = 15) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND balance = 23) */
