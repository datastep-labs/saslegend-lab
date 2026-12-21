/* Q639   3 kyu   A charge that stands out
   Comparing a row with its peers · crate tariffs

   A customer suspects one crate cost unusually much to ship. Check each amount against the other
   bills from the same crew.

   Set value to the total shipping charge. Each of the first five kilograms costs one credit. Each
   kilogram above five costs three credits.
   For each id, sum the other three values in its crew as others. Set ahead to 1 if this value is
   strictly above the mean of those three, otherwise 0.
   Return id, others and ahead. Exclude only the current row, even if another row has the same
   value.

   Output work.sl_result   id (number), others (number), ahead (number) */

/* Related reading   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 10   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=10
   Watch a group summary appear beside the detail observations. Decide which part of the total
   belongs to the current observation.
   How can a query keep a row’s own value available beside its group summary? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id crew :$2. kg;
  DATALINES;
1 A 6
2 A 7
3 A 1
4 A 0
5 B 8
6 B 9
7 B 4
8 B 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 12 | 1
   2 | 9 | 1
   3 | 19 | 0
   4 | 20 | 0
   5 | 26 | 1
   6 | 23 | 1
   7 | 36 | 0
   8 | 35 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch kg=8. Step
   through the calculation and compare with the expected output. For a procedure,
   inspect the intermediate table in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, others num, ahead num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=8) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 12 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 9 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 19 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 20 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 26 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 23 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 36 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 35 AND ahead = 0) */
