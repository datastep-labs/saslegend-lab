/* Q1043   6 kyu   The meter exchange
   Multiple VAR fields in one transpose

   The west workshop claims its new meter runs hotter than the one in the east. An engineer wants to
   compare the same measurement across both sites.

   Use PROC TRANSPOSE on work.sl_meter so each measurement becomes a row and each site becomes a
   column.
   Return metric, east and west. Store the lowercase measurement names used and sold in metric. Omit
   the batch number.

   Output work.sl_result   metric (text), east (number), west (number) */

/* Read first   Douglas Zirbel (2017)
   The PROC TRANSPOSE Cookbook
   PDF page 4   https://saslexicon.org/MWSUG/2017/MWSUG-2017-TT07.pdf#page=4
   Look at how an ID value and a prefix join to make a legal SAS variable name.
   How many rows should two VAR fields produce when there is no BY group? */

/* Prepared inputs */
DATA work.sl_meter;
  INPUT site :$4. batch used sold;
  DATALINES;
west 17 20 8
east 18 12 9
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   metric | east | west
   used | 12 | 20
   sold | 9 | 8
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | Table viewer
   Which pair belongs to the sold row, east first?
   Run the program and open WORK.SL_RESULT in Libraries. Check that batch has
   disappeared even though it holds numeric values.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (metric CHAR(8), east num, west num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=2) */
/* @assert row_count(work.sl_result, equals=1, where=metric = 'used' AND east = 12 AND west = 20) */
/* @assert row_count(work.sl_result, equals=1, where=metric = 'sold' AND east = 9 AND west = 8) */
