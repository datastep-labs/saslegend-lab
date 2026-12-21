/* Q921   5 kyu   Unsold seats on the group pass
   Many-to-one merge · mixed counters

   A sponsor buys a minimum block of seats for each group at a door. How many tickets could be
   handed to the waiting list after each arrival?

   Extract every digit from label in its original order, then read the result as one integer named
   value. Every label contains a digit.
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
  INPUT id crew :$2. label :$32.;
  DATALINES;
1 A R06
2 A ZZ0
3 A 0b08
4 A 1A
5 B G4J
6 B A0-6
7 B Z-08
8 B 04-K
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
   1 | 0
   2 | 4
   3 | 0
   4 | 3
   5 | 1
   6 | 0
   7 | 0
   8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch label=G4J.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND shortfall = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 1) */
