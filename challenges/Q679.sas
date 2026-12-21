/* Q679   3 kyu   A rack blocking the view
   Comparing a row with its peers · abandoned bins

   A floor planner suspects a rack is wider than its three immediate alternatives average. Test the
   claim for every rack in the section.

   Set value to the number of comma-separated positions in bins. Empty positions count, including
   those at the edges. No field is quoted.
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
  INPUT id crew :$2. bins :$32.;
  DATALINES;
1 A X
2 A A,,B
3 A Q
4 A ,,Z
5 B ,P
6 B ,,,
7 B D,
8 B ,B,C,
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 7 | 0
   2 | 5 | 1
   3 | 7 | 0
   4 | 5 | 1
   5 | 10 | 0
   6 | 8 | 1
   7 | 10 | 0
   8 | 8 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch bins=,P.
   Step through the calculation and compare with the expected output. For a procedure,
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 7 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 7 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 10 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 8 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 10 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 8 AND ahead = 1) */
