/* Q941   5 kyu   Extend the booking
   Many-to-one merge · calendar nights

   Each branch offers a different long-stay deal. A travel agent needs to tell each guest how many
   more nights would secure it.

   Set value to the nights between the ISO dates arrive and leave. A same-day stay has zero nights.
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
  INPUT id crew :$2. arrive :$32. leave :$32.;
  DATALINES;
1 A 2024-02-29 2024-02-29
2 A 2024-02-26 2024-03-03
3 A 2024-01-31 2024-02-01
4 A 2024-01-30 2024-02-07
5 B 2024-04-04 2024-04-10
6 B 2025-02-21 2025-03-01
7 B 2024-06-11 2024-06-15
8 B 2024-12-29 2025-01-02
;
RUN;

DATA work.sl_rules;
  INPUT crew :$2. target;
  DATALINES;
A 4
B 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | shortfall
   1 | 4
   2 | 0
   3 | 3
   4 | 0
   5 | 0
   6 | 0
   7 | 1
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   arrive=2024-04-04, leave=2024-04-10. Step through the calculation and compare with
   the expected output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND shortfall = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 1) */
