/* Q1146   7 kyu   Two paper rolls
   Positional reads with two SET statements

   A labeling machine feeds a front and back sticker onto each jar. If either roll runs out, the
   operator stops the line before the next jar.

   Use two separate SET statements in one DATA step. Pair each row in work.sl_left with the row in
   the same position in work.sl_right. The rolls can have different lengths and have no common key.
   Return cycle (starting at 1), left_code and right_code for complete pairs only. Preserve the
   order on both rolls.

   Output work.sl_result   cycle (number), left_code (text), right_code (text) */

/* Read first   Renu Gehring (2009)
   Multiple Set Statements in a Data Step: A Powerful Technique for Combining and Aggregating
   Complex Data
   PDF page 3   https://saslexicon.org/PNWSUG/2009/Gehring__Renu_-_Multiple_Set_Statements_in_a_Data_Step.pdf#page=3
   Compare a single SET with two table names to two separate reads. Follow the shorter input to the
   point where it ends.
   Which input runs out of observations first? */

/* Prepared inputs */
DATA work.sl_left;
  INPUT code :$2.;
  DATALINES;
K1
K7
K2
K9
;
RUN;

DATA work.sl_right;
  INPUT code :$2.;
  DATALINES;
B9
B1
B6
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   cycle | left_code | right_code
   1 | K1 | B9
   2 | K7 | B1
   3 | K2 | B6
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which code appears alongside K7?
   Pause after a read. Check that both code values survive despite sharing an input
   column name.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (cycle num, left_code CHAR(2), right_code CHAR(2));
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=cycle = 1 AND left_code = 'K1' AND right_code = 'B9') */
/* @assert row_count(work.sl_result, equals=1, where=cycle = 2 AND left_code = 'K7' AND right_code = 'B1') */
/* @assert row_count(work.sl_result, equals=1, where=cycle = 3 AND left_code = 'K2' AND right_code = 'B6') */
