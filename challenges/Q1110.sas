/* Q1110   4 kyu   Who carries the team?
   Conditional totals on detail rows

   The coach is planning for absences. Which teams depend on a single active player for more than
   half of all their points?

   Use PROC SQL to find active players whose points exceed half of their team’s active points in
   work.sl_team. Only players with active equal to 1 contribute. All points are nonnegative.
   Return player, total and margin. Total is the active team total. Margin is the player’s points
   minus all active teammates’ points combined. Exclude exact ties.

   Output work.sl_result   player (text), total (number), margin (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 12   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=12
   Follow a group statistic into a detail-level decision. Locate which fields define the comparison
   population.
   What two quantities must be compared before deciding that a player supplies a majority? */

/* Prepared inputs */
DATA work.sl_team;
  INPUT player :$3. team :$1. active pts;
  DATALINES;
Ada A 1 8
Bob A 1 3
Cy A 0 12
Dee A 1 2
Eli B 1 4
Fay B 1 4
Gus C 1 5
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   player | total | margin
   Ada | 13 | 3
   Gus | 5 | 5
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many active points do Ada’s teammates contribute without Ada?
   Run the program and open WORK.SL_RESULT in Libraries. Test the evenly split team, the
   inactive high scorer and the only player on a team.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (player CHAR(3), total num, margin num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Ada' AND total = 13 AND margin = 3) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Gus' AND total = 5 AND margin = 5) */
