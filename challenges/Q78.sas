/* Q78   5 kyu   The relay draw
   Pair generation with SQL

   Rival clubs are forming mixed relay pairs for a charity meet. The organizer wants close matches,
   and the same two runners should get only one invitation.

   Pair runners from different clubs when their times differ by at most two seconds. Include every
   qualifying pair exactly once.
   Return the smaller id as left_id, the larger as right_id and the absolute time difference as gap.

   Output work.sl_result   left_id (number), right_id (number), gap (number) */

/* Read first   Kirk Paul Lafler (2017)
   Advanced Programming Techniques with PROC SQL
   PDF page 15   https://saslexicon.org/SUGI_SGF/2017/0930-2017.pdf#page=15
   A join first defines possible pairs. Rules about direction and identity determine whether a pair
   is counted once or twice.
   Can swapping the two runners create a new team? */

/* Prepared inputs */
DATA work.sl_feed;
  INPUT id club :$4. seconds;
  DATALINES;
4 W 13
1 E 10
3 E 12
2 W 11
5 N 14
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   left_id | right_id | gap
   4 | 5 | 1
   1 | 2 | 1
   3 | 4 | 1
   3 | 5 | 2
   2 | 3 | 1
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_feed?
   If you use a DATA step, stop just after reading the first observation. Watch id,
   club, seconds as you step to the next row. If you use a procedure, inspect its output
   in Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (left_id num, right_id num, gap num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=left_id = 1 AND right_id = 2 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=left_id = 2 AND right_id = 3 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=left_id = 3 AND right_id = 4 AND gap = 1) */
/* @assert row_count(work.sl_result, equals=1, where=left_id = 3 AND right_id = 5 AND gap = 2) */
/* @assert row_count(work.sl_result, equals=1, where=left_id = 4 AND right_id = 5 AND gap = 1) */
