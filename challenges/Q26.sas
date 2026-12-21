/* Q26   5 kyu   Beat the local average
   Correlated subqueries

   The local leagues play against very different opponents. Scouts want to see who stands out at
   home before scheduling a regional trial.

   Keep players whose score is strictly above the mean of their own league. Include the player’s
   score in that mean. Exclude anyone exactly at the mean.

   Output work.sl_result   player (text), score (number) */

/* Read first   Christianna Williams (2016)
   Mastering Data Summarization with PROC SQL
   PDF page 11   https://support.sas.com/resources/papers/proceedings16/6481-2016.pdf#page=11
   Follow one individual score through the comparison with its own group mean. Work out what a score
   equal to that mean should do.
   When comparing one score with its own league mean, which records belong in the denominator? */

/* Prepared inputs */
DATA work.sl_games;
  INPUT player :$4. league :$3. score;
  DATALINES;
Al A 2
Bo A 4
Cy A 6
Di B 20
Ed B 30
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   player | score
   Cy | 6
   Ed | 30
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which rows explain the first difference?
   Run the program with F4. Open WORK.sl_games in Libraries and compare the rows with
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
    CREATE TABLE work.sl_result (player CHAR(64), score num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Cy' AND score = 6) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Ed' AND score = 30) */
