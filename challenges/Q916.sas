/* Q916   5 kyu   A voucher top-up
   Many-to-one merge · badge suffixes

   A sponsor promises every exhibitor a minimum number of meals. Use each gate’s agreement to
   calculate how many vouchers to add.

   Set value to the integer represented by the last hyphen-separated part of badge. Ignore leading
   zeros in that part.
   Find the target for each row’s crew in work.sl_rules. Set shortfall to the extra amount needed to
   reach that target.
   Use zero if the target is already reached. Return id and shortfall for every record.

   Output work.sl_result   id (number), shortfall (number) */

/* Related reading   Arthur L. Carpenter (2015)
   DATA Step Merging Techniques: From Basic to Innovative
   PDF page 2   https://www.wuss.org/proceedings/2015/wuss2015.087.at.pdf#page=2
   Draw the two input columns side by side for a single key. Decide what to keep when only one table
   contributes a row.
   How many detail records can use the same matching rule? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. badge :$32.;
  DATALINES;
1 A Z-008
2 A NE-X-08
3 A N-0
4 A R-A-4
5 B Q-6
6 B E-006
7 B W-01
8 B S-004
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 6
B 7
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | shortfall
   1 | 0
   2 | 0
   3 | 6
   4 | 2
   5 | 1
   6 | 1
   7 | 6
   8 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch badge=Q-6.
   Step through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, shortfall num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 3) */
