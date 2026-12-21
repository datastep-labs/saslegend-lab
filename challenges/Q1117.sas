/* Q1117   5 kyu   The one-day gap
   Self join with an offset and missing partners

   A river gauge missed a whole day during a storm. A two-day rise could make tomorrow’s report look
   much more dramatic than it was.

   Use PROC SQL to compare each gauge reading in work.sl_gauge to that same gauge exactly one day
   earlier. There is at most one reading per gauge and day.
   Return id and prior, the previous calendar day’s reading. Keep every id and leave prior missing
   when that day has no observation.

   Output work.sl_result   id (number), prior (number) */

/* Read first   Cynthia Trinidad (2015)
   Nifty Uses of SQL Reflexive Join and Subquery in SAS
   PDF page 3   https://support.sas.com/resources/papers/proceedings15/3455-2015.pdf#page=3
   Compare a join that drops missing partners with one that retains them. Decide which copy of the
   input must stay complete.
   Which observation should survive when there is no partner in the second copy? */

/* Prepared inputs */
DATA work.sl_gauge;
  INPUT id gauge :$1. day value;
  DATALINES;
1 A 1 4
2 B 1 8
3 A 2 6
4 A 4 9
5 B 2 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   id | prior
   1 | .
   2 | .
   3 | 4
   4 | .
   5 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which prior value belongs to id 4?
   Run the program and open WORK.SL_RESULT in Libraries. Check the first observation per
   gauge and the record that follows a missing day.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (id num, prior num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=id = 1 AND prior = .) */
/* @assert row_count(work.sl_result, equals=1, where=id = 2 AND prior = .) */
/* @assert row_count(work.sl_result, equals=1, where=id = 3 AND prior = 4) */
/* @assert row_count(work.sl_result, equals=1, where=id = 4 AND prior = .) */
/* @assert row_count(work.sl_result, equals=1, where=id = 5 AND prior = 8) */
