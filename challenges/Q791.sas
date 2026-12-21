/* Q791   5 kyu   Clear the reserved bays
   Many-to-one merge · empty berths

   The film crew has asked for different numbers of empty spaces in different lots. Which lots still
   need cars moved?

   Set value to the number of empty bays. A dot means vacant. Every recorded number, including zero,
   means occupied.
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
  INPUT id crew :$2. bay1 bay2 bay3 bay4;
  DATALINES;
1 A . . . .
2 A 1 2 0 .
3 A 2 3 . .
4 A 1 2 0 3
5 B . . . .
6 B 0 . 2 .
7 B . . . 6
8 B . 0 . .
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 3
B 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | shortfall
   1 | 0
   2 | 2
   3 | 1
   4 | 3
   5 | 0
   6 | 2
   7 | 1
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bay1=.,
   bay2=., bay3=.. Step through the calculation and compare with the expected output.
   For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 1) */
