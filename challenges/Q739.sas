/* Q739   3 kyu   One slow boat home
   Comparing a row with its peers · night ferry

   A harbour officer flags crossings that took more whole hours than their three companions
   averaged. A long voyage must not raise its own benchmark.

   Set value to the number of whole hours from depart to dock. A smaller arrival time means the next
   day. Identical times mean zero elapsed hours.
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
  INPUT id crew :$2. depart :$32. dock :$32.;
  DATALINES;
1 A 01:30 01:30
2 A 00:10 04:10
3 A 05:15 13:15
4 A 23:00 00:00
5 B 17:00 23:00
6 B 22:00 04:00
7 B 23:45 07:45
8 B 09:30 14:15
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 13 | 0
   2 | 9 | 1
   3 | 5 | 1
   4 | 12 | 0
   5 | 18 | 0
   6 | 18 | 0
   7 | 16 | 1
   8 | 20 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch
   depart=17:00, dock=23:00. Step through the calculation and compare with the expected
   output. For a procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 13 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 9 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 12 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 18 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 18 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 16 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 20 AND ahead = 0) */
