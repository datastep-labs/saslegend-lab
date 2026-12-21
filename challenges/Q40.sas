/* Q40   4 kyu   Monthly champions
   Advanced capstone

   The arcade gives every monthly champion a free game. Two players are claiming a tie, and the
   owner needs the same rule to work next month.

   Complete champs for the two supplied months. Within the requested period, sum all rounds for each
   player.
   Write every player tied for the largest monthly total to that call’s destination.

   Output work.sl_result   player (text), total (number)
   Output work.sl_feb   player (text), total (number) */

/* Read first   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 10   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=10
   Find the comparison between each detail value and the maximum for its group. Consider what
   happens when two rows reach that maximum.
   How many players can tie at the maximum? */

/* Prepared inputs */
DATA work.sl_rounds;
  INPUT period :$7. player :$8. points;
  DATALINES;
2025-01 Ada 4
2025-01 Ada 3
2025-01 Jo 7
2025-01 May 5
2025-02 Ada 1
2025-02 May 6
2025-02 Jo 4
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result sl_feb;
QUIT;

/* Expected output
   work.sl_result
   player | total
   Ada | 7
   Jo | 7
   work.sl_feb
   player | total
   May | 6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Macro debugger
   Watch PERIOD when the next month starts. Does your maximum still belong to January?
   Choose Debug Macro and use the supplied arguments. Set a breakpoint on a macro
   statement before the value is used, then choose Start Debug.
   Optional pause: add this on its own line on its own line inside the macro before the
   decision you want to inspect.
   %pry
   Press F4 and inspect the variables. Remove the pause before Attempt.
*/
/* Your program */
%MACRO champs(period=2025-01,out=work.sl_result);
  /* Your code here */
%MEND champs;

/* Test runner */
%champs()
%champs(period=2025-02,out=work.sl_feb)

/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (player CHAR(64), total num);
  QUIT;
%END;
%IF NOT %SYSFUNC(EXIST(work.sl_feb)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_feb (player CHAR(64), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Ada' AND total = 7) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Jo' AND total = 7) */
/* @assert row_count(work.sl_feb, equals=1) */
/* @assert row_count(work.sl_feb, equals=1, where=player = 'May' AND total = 6) */
