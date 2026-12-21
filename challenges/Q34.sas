/* Q34   4 kyu   Weekly scoreboard
   Macro dates and SQL

   A match finished just before midnight on Sunday. The coach needs it on the correct weekly board
   when the next report runs on Monday.

   Complete board for an ISO Monday and an output table. Sum points by team for that Monday through
   the following Sunday.
   Run the same logic for both supplied weeks. Include only teams with games inside each week.

   Output work.sl_result   team (text), total (number)
   Output work.sl_nextweek   team (text), total (number) */

/* Read first   Derek Morgan (2024)
   The Essentials of SAS Dates and Times
   PDF page 16   https://www.wuss.org/proceedings/2024/WUSS-2024-Paper-143.pdf#page=16
   Compare the effects of alignment when moving between periods. Mark the first included date and
   the next period’s first date on a calendar.
   Which boundary belongs to the following reporting period? */

/* Prepared inputs */
DATA work.sl_matches;
  INPUT team :$4. played :$10. points;
  DATALINES;
A 2025-01-05 2
A 2025-01-06 5
B 2025-01-07 7
A 2025-01-12 3
B 2025-01-13 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result sl_nextweek;
QUIT;

/* Expected output
   work.sl_result
   team | total
   A | 8
   B | 7
   work.sl_nextweek
   team | total
   B | 9
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Compare the two MONDAY arguments before creating any rows. Where does the week
   change?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO board(monday=2025-01-06,out=work.sl_result);
  /* Your code here */
%MEND board;

/* Test runner */
%board()
%board(monday=2025-01-13,out=work.sl_nextweek)

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (team CHAR(64), total num);
  QUIT;
%END;
%IF NOT %SYSFUNC(EXIST(work.sl_nextweek)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_nextweek (team CHAR(64), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'A' AND total = 8) */
/* @assert row_count(work.sl_result, equals=1, where=team = 'B' AND total = 7) */
/* @assert row_count(work.sl_nextweek, equals=1) */
/* @assert row_count(work.sl_nextweek, equals=1, where=team = 'B' AND total = 9) */
