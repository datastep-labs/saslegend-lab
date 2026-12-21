/* Q1126   7 kyu   A basket of three
   Parallel numeric arrays

   A greengrocer has three scales sharing one receipt printer. An apprentice thinks the second scale
   is charging the price of the first.

   Use two arrays on work.sl_basket. Pair each quantity q1 through q3 with the price p1 through p3
   at the same position.
   Return basket, the number of complete pairs as pairs, and their combined cost as cost. Count a
   zero as known. Use zero for both results when no pair is complete.

   Output work.sl_result   basket (number), pairs (number), cost (number) */

/* Read first   Steve First and Teresa Schudrowitz (2005)
   Arrays Made Easy: An Introduction to Arrays and Array Processing
   PDF page 2   https://support.sas.com/resources/papers/proceedings/proceedings/sugi30/242-30.pdf#page=2
   Compare the positions in the two temperature arrays. The same index identifies a measurement and
   its converted value.
   Why must the two lists be written in the same order? */

/* Prepared inputs */
DATA work.sl_basket;
  INPUT basket q1 q2 q3 p1 p2 p3;
  DATALINES;
1 2 3 1 4 5 7
2 . 0 2 4 6 .
3 . . . 2 1 3
;
RUN;

PROC DATASETS LIBRARY=work NOLIST NOWARN;
  DELETE sl_result;
QUIT;

/* Expected output
   work.sl_result
   basket | pairs | cost
   1 | 3 | 30
   2 | 1 | 0
   3 | 0 | 0
*/

/* F4 runs the entire file. Edit only between Your program and Test runner. */

/* Studio tip | DATA step debugger
   Which position counts as a complete pair on basket 2?
   Pause after a read. Check the count as well as the cost when a complete pair has
   quantity zero.
*/
/* Your program */
/* Your code here. Create work.sl_result. */

/* Test runner */
/* Leave checks runnable until your program creates the output. */
%IF NOT %SYSFUNC(EXIST(work.sl_result)) %THEN %DO;
  PROC SQL;
    CREATE TABLE work.sl_result (basket num, pairs num, cost num);
  QUIT;
%END;

/* SASLegend checks */
/* @assert clean_log */
/* @assert row_count(work.sl_result, equals=3) */
/* @assert row_count(work.sl_result, equals=1, where=basket = 1 AND pairs = 3 AND cost = 30) */
/* @assert row_count(work.sl_result, equals=1, where=basket = 2 AND pairs = 1 AND cost = 0) */
/* @assert row_count(work.sl_result, equals=1, where=basket = 3 AND pairs = 0 AND cost = 0) */
