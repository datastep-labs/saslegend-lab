/* Q53   5 kyu   Combo breaker
   State across rows

   The game awards a badge for the longest chain of hits. The score counter remembers total hits,
   but nobody wrote down where a miss broke the chain.

   In turn order within each player, a hit of 1 extends a combo and a miss of 0 ends it.
   Report each player’s longest uninterrupted sequence of hits. Use zero for a player who never
   hits.

   Output work.sl_result   player (text), longest (number) */

/* Related reading   Ronald Cody (2010)
   Longitudinal Data Techniques: Looking Across Observations
   PDF page 4   https://www.wuss.org/proceedings/2010/wuss2010.3045_5_tut-cody.tt.pdf#page=4
   Mark the first observation of each group. Then mark the gaps inside a group and decide how much
   history to keep after each gap.
   What resets between players and what resets after a missed turn? */

/* Prepared inputs */
DATA work.sl_combo;
  INPUT player :$4. turn hit;
  DATALINES;
A 1 1
A 2 1
A 3 0
A 4 1
B 1 0
B 2 0
C 1 0
C 2 1
C 3 1
C 4 1
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   player | longest
   A | 2
   B | 0
   C | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   What changes after you read the first row of sl_combo?
   If you use a DATA step, stop just after reading the first observation. Watch player,
   turn, hit as you step to the next row. If you use a procedure, inspect its output in
   Libraries.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (player CHAR(64), longest num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'A' AND longest = 2) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'B' AND longest = 0) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'C' AND longest = 3) */
