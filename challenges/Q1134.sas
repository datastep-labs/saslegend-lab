/* Q1134   4 kyu   The daily pass
   Expanding intervals into a temporary lookup

   The ferry office posts a weekly fare list on Monday. Special events can replace the fare for
   several days, sometimes more than once.

   In work.sl_pass each row sets a fare from first_day through last_day, including both ends. Days
   are integers from 1 to 7. A later rule in the input replaces an earlier rule on any overlapping
   day.
   Load the fares into a temporary array once. For every row of work.sl_visits return visit and
   fare. Leave uncovered days missing. A free pass has fare zero.

   Output work.sl_result   visit (number), fare (number) */

/* Read first   Arthur L. Carpenter (2014)
   Using Arrays to Quickly Perform Fuzzy Merge Look-ups: Case Studies in Efficiency
   PDF page 4   https://saslexicon.org/MWSUG/2014/MWSUG-2014-BB07.pdf#page=4
   Follow the change from one row per covered date to a table of values held in memory.
   What happens to the lookup when a later interval covers a day that already has a fare? */

/* Prepared inputs */
DATA work.sl_pass;
  INPUT first_day last_day price;
  DATALINES;
1 4 8
3 5 6
5 5 0
7 7 4
;
RUN;

DATA work.sl_visits;
  INPUT visit day;
  DATALINES;
1 3
2 1
3 5
4 6
5 7
6 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   visit | fare
   1 | 6
   2 | 8
   3 | 0
   4 | .
   5 | 4
   6 | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which fare wins on day 5?
   Pause after a read. Verify that the day with no rule differs from the day with a free
   pass.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (visit num, fare num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=6) */
/* @assert row_count(work.sl_result, equals=1, where=visit = 1 AND fare = 6) */
/* @assert row_count(work.sl_result, equals=1, where=visit = 2 AND fare = 8) */
/* @assert row_count(work.sl_result, equals=1, where=visit = 3 AND fare = 0) */
/* @assert row_count(work.sl_result, equals=1, where=visit = 4 AND fare = .) */
/* @assert row_count(work.sl_result, equals=1, where=visit = 5 AND fare = 4) */
/* @assert row_count(work.sl_result, equals=1, where=visit = 6 AND fare = 6) */
