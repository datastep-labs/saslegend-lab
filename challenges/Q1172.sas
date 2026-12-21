/* Q1172   6 kyu   The gap after a tie
   Descending competition ranks with TIES=LOW

   The scoreboard has two players tied for first. The next player wants to know why the silver medal
   box is empty.

   Use PROC RANK on work.sl_scores. Highest score wins. Tied players share the earliest place they
   occupy and the next distinct score keeps its original position.
   Return player and place. For example, when two players share first place, the next player is
   third.

   Output work.sl_result   player (text), place (number) */

/* Read first   Jonas V. Bilenas (2009)
   Using PROC RANK and PROC UNIVARIATE to Rank or Decile Variables
   PDF page 3   https://saslexicon.org/NESUG/2009/AP01.pdf#page=3
   Compare the positions given to equal scores by the mean, low, high and dense rules. Follow the
   first distinct score after a tie.
   Which rank must the next score receive after a two-way tie at the top? */

/* Prepared inputs */
DATA work.sl_scores;
  INPUT player :$2. score;
  DATALINES;
Jo 14
Lu 20
Mo 8
Cy 20
Ed 14
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   player | place
   Jo | 3
   Lu | 1
   Mo | 5
   Cy | 1
   Ed | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   How many players ahead of Mo use a higher score?
   Run the program and open WORK.SL_RESULT in Libraries. Check that tied positions leave
   gaps and the last player gets rank 5.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (player CHAR(2), place num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=5) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Jo' AND place = 3) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Lu' AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Mo' AND place = 5) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Cy' AND place = 1) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'Ed' AND place = 3) */
