/* Q769   3 kyu   One burst above the rest
   Comparing a row with its peers · signal quorum

   A pilot claims a burst reached more receivers than the other three tests usually did. Check every
   burst against its three companions.

   Set value to the number of readings among r1, r2 and r3 that meet or exceed the row’s positive
   limit. Ignore missing readings.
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
  INPUT id crew :$2. r1 r2 r3 limit;
  DATALINES;
1 A 3 3 3 3
2 A 9 8 7 7
3 A 4 . 9 4
4 A 1 1 1 3
5 B . 1 5 5
6 B 5 6 7 6
7 B 9 9 9 7
8 B 4 . 6 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | others | ahead
   1 | 5 | 1
   2 | 5 | 1
   3 | 6 | 0
   4 | 8 | 0
   5 | 6 | 0
   6 | 5 | 1
   7 | 4 | 1
   8 | 6 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What happens to id 5 in your program?
   If you use a DATA step, pause after SET with the condition id = 5. Watch r1=., r2=1,
   r3=5. Step through the calculation and compare with the expected output. For a
   procedure, inspect the intermediate table in Libraries.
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
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND others = 6 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND others = 8 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND others = 6 AND ahead = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND others = 5 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND others = 4 AND ahead = 1) */
/* @assert row_count(work.sl_result, equals=1, where=id = 8 AND others = 6 AND ahead = 0) */
