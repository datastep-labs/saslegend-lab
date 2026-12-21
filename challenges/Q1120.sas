/* Q1120   3 kyu   The rolling dispatch book
   Self join with a bounded lookback

   A harbor is watching for sudden surges in shipments. Three quiet calendar days can pass between
   two lines of the dispatch book.

   Use PROC SQL to calculate each shipment’s history in work.sl_dispatch. Look back three calendar
   days at the same port. Include the day exactly three days earlier, and exclude every shipment on
   the current day.
   Return id, earlier and load. Count the eligible shipments in earlier and sum their crates in
   load. Use zero for both when the window is empty.

   Output work.sl_result   id (number), earlier (number), load (number) */

/* Read first   Steve Fleming (2016)
   Dataset Self-Joins for Aggregation
   PDF page 2   https://saslexicon.org/SCSUG/2016/Proc-SQL-Self-Join-for-Aggregation-Steve-Fleming.pdf#page=2
   Trace a current transaction through the joined history. Identify where the lower and upper time
   limits enter the matching rule.
   How can you keep a current shipment while selecting zero, one or several historical partners? */

/* Prepared inputs */
DATA work.sl_dispatch;
  INPUT id port :$1. day crates;
  DATALINES;
1 A 1 3
2 A 4 5
3 B 2 9
4 A 4 2
5 A 5 1
6 B 6 4
7 A 7 8
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | earlier | load
   1 | 0 | 0
   2 | 1 | 3
   3 | 0 | 0
   4 | 1 | 3
   5 | 2 | 7
   6 | 0 | 0
   7 | 3 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many crates count toward id 7’s lookback?
   Run the program and open WORK.SL_RESULT in Libraries. Both day 4 shipments must see
   the same history and neither may see the other.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, earlier num, load num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND earlier = 0 AND load = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND earlier = 1 AND load = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND earlier = 0 AND load = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND earlier = 1 AND load = 3) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND earlier = 2 AND load = 7) */
/* @assert row_count(work.sl_result, equals=1, where=id = 6 AND earlier = 0 AND load = 0) */
/* @assert row_count(work.sl_result, equals=1, where=id = 7 AND earlier = 3 AND load = 8) */
