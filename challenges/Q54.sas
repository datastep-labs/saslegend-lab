/* Q54   4 kyu   Ghost on the leaderboard
   Summaries and ties

   A player tapped Submit twice when the arcade went offline. After the network returned, a
   suspiciously high score appeared at the top of the board.

   For each player and game, keep just that player’s best score. An exact repeated submission adds
   nothing.
   Sum the game bests into total for each player. Equal bests in different games both count.

   Output work.sl_result   player (text), total (number) */

/* Related reading   Kirk Paul Lafler, Richann Jean Watson and Joshua M. Horstman (2023)
   The Battle of the Titans: DATA Step versus PROC SQL
   PDF page 16   https://www.wuss.org/proceedings/2023/WUSS-2023-Paper-155.pdf#page=16
   Count the matches for one key in each input before joining. Multiple occurrences on both sides
   can multiply the rows.
   Before aggregating, identify a key that distinguishes a repeated entry from two equally good
   games. */

/* Prepared inputs */
DATA work.sl_arcade;
  INPUT player :$5. game :$8. score;
  DATALINES;
Mira Maze 40
Mira Maze 40
Mira Dash 40
Noor Dash 20
Noor Dash 45
Noor Maze 31
Pax Dash 10
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   player | total
   Mira | 80
   Noor | 76
   Pax | 10
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_arcade in Libraries and compare the rows with
   the expected table. Inspect the SAS log for warnings. A PROC statement cannot be
   stepped through with the DATA step debugger.
*/
/* Your program */
PROC SQL;
  /* Your code here. Create work.sl_result. */
QUIT;

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (player CHAR(64), total num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Mira' AND total = 80) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Noor' AND total = 76) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Pax' AND total = 10) */
