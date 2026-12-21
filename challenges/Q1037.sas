/* Q1037   7 kyu   One row per branch
   BY, ID and VAR

   A library van is about to leave for the branches. Its driver wants art books and maps side by
   side on the loading sheet.

   Use PROC TRANSPOSE to make a shelf count for each branch in work.sl_shelf. The section codes name
   the output columns.
   Return branch, art and maps. Section order varies across branches.

   Output work.sl_result   branch (text), art (number), maps (number) */

/* Read first   Douglas Zirbel (2017)
   The PROC TRANSPOSE Cookbook
   PDF page 5   https://saslexicon.org/MWSUG/2017/MWSUG-2017-TT07.pdf#page=5
   Find the distinct jobs of BY, ID and VAR. One groups observations, one names columns and one
   supplies the values inside them.
   Which field belongs in a column heading and which belongs in a cell? */

/* Prepared inputs */
DATA work.sl_shelf;
  INPUT branch :$5. section :$4. copies;
  DATALINES;
North maps 2
North art 6
South art 4
South maps 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   branch | art | maps
   North | 6 | 2
   South | 4 | 3
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Where does the value 2 belong?
   Run the program and open WORK.SL_RESULT in Libraries. Check North and South
   separately. Their sections arrive in opposite orders.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (branch CHAR(5), art num, maps num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'North' AND art = 6 AND maps = 2) */
/* @assert row_count(work.sl_result, equals=1, where=branch = 'South' AND art = 4 AND maps = 3) */
