/* Q951   4 kyu   A seat on the committee
   Many-to-one merge · member milestones

   Each chapter has a service requirement for joining its committee. Show applicants how many more
   anniversaries stand between them and a seat.

   Set value to the number of whole membership years completed between the ISO dates joined and
   today_iso. Count an anniversary on the day it occurs.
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
  INPUT id crew :$2. joined :$32. today_iso :$32.;
  DATALINES;
1 A 2017-05-04 2023-05-04
2 A 2015-03-10 2024-03-09
3 A 2018-06-04 2024-06-04
4 A 2019-08-01 2023-08-01
5 B 2020-03-01 2024-03-15
6 B 2024-01-01 2025-01-01
7 B 2016-12-12 2024-12-12
8 B 2023-12-31 2024-01-01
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
   3 | 0
   4 | 2
   5 | 3
   6 | 6
   7 | 0
   8 | 7
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   joined=2020-03-01, today_iso=2024-03-15. Step through the calculation and compare
   with the expected output. For a procedure, inspect the intermediate table in
   Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND shortfall = 2) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND shortfall = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND shortfall = 6) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND shortfall = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND shortfall = 7) */
