/* Q53   5 kyu   Combo breaker
   State across rows

   Each hit extends a combo. A miss resets it to zero. Return the longest uninterrupted run of hits for each player, including players who never hit. Input is in play order within player.

   Use work.sl_combo. Create the following output.
   work.sl_result   player, longest
   Choose Test or Attempt in SASLegend. */

/* Read first   Ian Whitlock (2007)
   How to Think Through the SAS DATA Step
   PDF page 17   https://support.sas.com/resources/papers/proceedings/proceedings/forum2007/208-2007.pdf#page=17
   At what point in an iteration is the group boundary known? */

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
DATA work.sl_result;
  SET work.sl_combo;
  LENGTH longest 8;
  /* Your code here */
RUN;

/* Test runner */
/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'A' AND longest = 2) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'B' AND longest = 0) */
/* @assert row_count(work.sl_result, equals=1, where=player = 'C' AND longest = 3) */
