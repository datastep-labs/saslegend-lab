/* Q1089   5 kyu   Reconcile the membership lists
   FULL JOIN and COALESCE

   The club has just changed membership systems. The secretary needs separate mailings for new
   members, returning members and people who left.

   Use PROC SQL to compare unique numeric IDs in work.sl_old and work.sl_new. Include every ID
   appearing on either list.
   Return id and status. Use Stayed when present on both, Left for old only and Joined for new only.
   All IDs are known.

   Output work.sl_result   id (number), status (text) */

/* Read first   Christianna S. Williams (2012)
   Queries, Joins, and WHERE Clauses, Oh My!! Demystifying PROC SQL
   PDF page 26   https://saslexicon.org/SESUG/2012/HW-06.pdf#page=26
   See how the join key is recovered from either table in a full join. Check which values a
   one-sided row contributes.
   Which side can supply a key when the other side has no matching record? */

/* Prepared inputs */
DATA work.sl_old;
  INPUT id;
  DATALINES;
11
13
16
;
RUN;

DATA work.sl_new;
  INPUT id;
  DATALINES;
13
14
16
20
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | status
   11 | Left
   13 | Stayed
   14 | Joined
   16 | Stayed
   20 | Joined
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many people appear on both lists?
   Run the program and open WORK.SL_RESULT in Libraries. Both new-only IDs must survive
   with their original numbers.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, status CHAR(8));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 11 AND status = 'Left') */
/* @assert row_count(work.sl_result, equals=1, where=id = 13 AND status = 'Stayed') */
/* @assert row_count(work.sl_result, equals=1, where=id = 14 AND status = 'Joined') */
/* @assert row_count(work.sl_result, equals=1, where=id = 16 AND status = 'Stayed') */
/* @assert row_count(work.sl_result, equals=1, where=id = 20 AND status = 'Joined') */
